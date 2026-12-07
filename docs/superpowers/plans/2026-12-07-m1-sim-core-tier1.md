# M1: Sim Core, Tier 1, Greybox — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Tier 1 (the town council) is playable end to end with chips and text: career start → 4 weeks of bills, meetings, fundraising, going public, heat, journalist and scandals → election → ending + recap + Codex. Firebase and Gemini are gone.

**Architecture:** A pure-Dart, deterministic simulation in `lib/sim/` built as a reducer: `CareerState reduce(CareerState, PlayerAction)` plus `legalActions(state)`. Content and every number live in JSON under `assets/content/`. Riverpod 3 notifiers in `lib/game/` wrap the reducer and autosave to local JSON files. Greybox Flutter screens in `lib/ui/` render state and dispatch actions. A headless sweep tool plays thousands of bot careers.

**Tech Stack:** Flutter 3.50.1 (fvm), Dart 3.14, Riverpod 3 codegen, Freezed 3 + json_serializable, path_provider, flame_audio (kept for music/SFX).

**Spec:** `docs/superpowers/specs/2026-12-04-game-redesign-design.md` (M1 = §9 first bullet; game rules §4; architecture §6).

**Branch:** `feat/m1-sim-core` created from `chore/flutter-3.50-upgrade` (not yet merged to main).

## Global Constraints

- All commands through `fvm flutter` / `fvm dart`.
- `lib/sim/**` imports nothing from `package:flutter` (enforced by `test/sim/purity_test.dart`, Task 2).
- Every game number comes from `assets/content/tunables.json` (`Tunables`); no literals for balance values in `lib/sim/rules/`.
- Determinism: same content + same seed + same action list ⇒ identical `CareerState` (`==`). All randomness goes through `SimRng`, whose state is stored in `CareerState.rngState`.
- No network: no Firebase, no Gemini, no `http`, no `flutter_dotenv`, no `env` asset; macOS entitlements carry no network keys.
- Bundle id `co.cococode.sustainaville` on iOS and macOS. iOS deployment target 17.0, macOS 14.0.
- Fictional content only; Codex entries cite ≥ 2 real sources each and are flagged `reviewed: false` until the owner reviews them.
- Anti-goals (spec §1): no lecturing copy, no partisan framing, every action shows what changed.
- M1 is tier 1 only. Winning the tier 1 election ends the M1 career with ending `promoted` ("The region awaits", M3 continues it).
- Save files carry `schemaVersion: 1`.

## Review Focus

- **Save and quit mid-meeting, then resume:** the meeting, patience, RNG state and bill edits must come back exactly. Test in Task 10 (`resume mid-meeting restores identical state`).
- **No dead ends:** with 0 money, all patience spent, or every character met, the player can always reach the vote and the election. Test in Task 9 (`legalActions never empty until career ends`, run over 500 random careers).
- **A bill can't be edited to nothing:** cutting clauses must stop at 1. Test in Task 6 (`cannot cut the last clause`).
- **Resources never go out of range:** money ≥ 0, opinion and heat in 0..100, even after stacked scandals. Test in Task 8 (`resources stay in range under stacked scandals`).
- **Content referencing missing ids** (clause in a bill template, event spawning an unknown bill, a line key with no lines) fails loudly at load, not mid-game. Test in Task 3 (`validator reports dangling references`).

---

### Task 1: Strip the prototype and set identity

**Files:**
- Delete: `lib/firebase_options.dart`, `lib/services/` (all), `lib/state/`, `lib/templates/`, `lib/test/`, `lib/data/`, `lib/ui/screens/game/`, `lib/ui/dialogs/`, `lib/ui/snackbars/`, `lib/ui/widgets/onboarding_tooltip.dart`, `lib/ui/screens/menu/widgets/profile_*.dart`, `lib/components/` (all), `lib/utils/sprites/`, `lib/utils/animations/`, `lib/utils/json/`, `lib/utils/strings/`, `test/game_state_data_roundtrip_test.dart`, `firebase.json`, `.firebaserc`, `.firebase/`, `ios/Runner/GoogleService-Info.plist`, `macos/Runner/GoogleService-Info.plist`, `game.txt`, `round.text`, `bills.txt`, `chat.txt`.
- Modify: `pubspec.yaml` (remove `cloud_firestore`, `cloud_functions`, `firebase_*`, `google_generative_ai`, `flutter_dotenv`, `http`, `super_tooltip`, `string_similarity`, `image`; remove `env` and asset folders for deleted components only if no remaining code uses them — keep `assets/images/ui/` and `assets/audio/`; add `path_provider`), `lib/main.dart` (no dotenv/Firebase init), `lib/ui/screens/menu/widgets/menu_content.dart` (buttons: New career, Continue, Codex; each a no-op `onPressed` stub until Task 11), `ios/Runner.xcodeproj/project.pbxproj` + `macos/Runner/Configs/AppInfo.xcconfig` (bundle id `co.cococode.sustainaville`, iOS target 17.0), `ios/Podfile` (`platform :ios, '17.0'`), `macos/Runner/*.entitlements` (remove `network.server`/`network.client`), `README.md` (drop the env/Gemini setup section), `.gitignore`.
- Test: `test/app_smoke_test.dart`

- [ ] **Step 1: Write the failing test** `app boots to the title menu without Firebase`: `pumpWidget(const App())`, pump through the splash (`pumpAndSettle` with the splash duration), expect `find.text('New career')` and `find.text('Continue')` each `findsOneWidget`.
- [ ] **Step 2: Run** `fvm flutter test test/app_smoke_test.dart` → Expected: FAIL (no "New career" text / Firebase init error).
- [ ] **Step 3: Delete and modify the files above**; `fvm flutter pub get`; fix imports until `fvm flutter analyze` reports 0 errors.
- [ ] **Step 4: Run** `fvm flutter test` → Expected: PASS. Run `grep -rniE "firebase|gemini|dotenv" lib pubspec.yaml ios/Runner macos/Runner` → Expected: no matches.
- [ ] **Step 5: Run** `fvm flutter build macos --debug` and `fvm flutter build ios --simulator --debug` → Expected: both `✓ Built`.
- [ ] **Step 6: Commit** `chore: remove Firebase, Gemini and prototype game code; new bundle id`.

### Task 2: Sim foundation — RNG, world stats, score, purity guard

**Files:**
- Create: `lib/sim/rng.dart`, `lib/sim/model/world.dart`, `lib/sim/rules/score.dart`
- Test: `test/sim/rng_test.dart`, `test/sim/score_test.dart`, `test/sim/purity_test.dart`

**Interfaces — Produces:**
- `class SimRng { SimRng(int state); int get state; int nextInt(int maxExclusive); double nextDouble(); bool chance(double p); T pick<T>(List<T> items); List<T> sample<T>(List<T> items, int n); T weighted<T>(List<T> items, double Function(T) weight); }` — splitmix64-style PRNG over a 64-bit int state; `state` is the full serialisable state.
- `enum Stat { emissions, airWater, nature, jobs, costOfLiving }`; `const sustainabilityStats = [Stat.emissions, Stat.airWater, Stat.nature]`; `const lowerIsBetter = {Stat.emissions, Stat.costOfLiving}`.
- `@freezed abstract class WorldStats { double emissions, airWater, nature, jobs, costOfLiving; double operator[](Stat s); WorldStats apply(Map<Stat, double> deltas) /* clamps 0..100 */; }` with JSON.
- `double worldFixed({required WorldStats start, required WorldStats now, required WorldStats target})` → 0..100: for each sustainability stat, progress = (now − start)/(target − start) (works for both directions because target is below start for emissions), clamped to 0..1; result = 100 × mean.

- [ ] **Step 1: Write failing tests:**
  - `same seed gives same sequence` (two `SimRng(42)`, 100 `nextInt(1000)` equal), `state round-trips` (`SimRng(r.state)` continues identically), `weighted never picks zero-weight items` (10k draws).
  - `worldFixed is 0 at start and 100 at target`, `worldFixed clamps overshoot to 100 and regression to 0`, `emissions progress counts downward` (start 70, target 30, now 50 ⇒ emissions progress 0.5).
  - `purity_test`: read every file under `lib/sim/` and expect none contains `package:flutter`.
- [ ] **Step 2: Run** `fvm flutter test test/sim` → Expected: FAIL (missing files).
- [ ] **Step 3: Implement** the interfaces above; `fvm dart run build_runner build -d`.
- [ ] **Step 4: Run** `fvm flutter test test/sim` → Expected: PASS.
- [ ] **Step 5: Commit** `feat(sim): seeded rng, world stats, world-fixed score`.

### Task 3: Content models, tunables, loader, validator

**Files:**
- Create: `lib/sim/content/content.dart` (Freezed models), `lib/sim/content/tunables.dart`, `lib/sim/content/content_loader.dart`, `lib/sim/content/validate.dart`, `test/fixtures/content/*.json` (a minimal valid pack: 6 archetypes, 10 clauses, 4 bill templates, 4 events, 3 donors, 2 campaigns, 3 codex entries, lines for every outcome key, tunables).
- Test: `test/sim/content_test.dart`

**Interfaces — Produces** (all Freezed + JSON, ids are `String`):
- `Archetype { id, title, role /* 'councillor' | 'donor' | 'journalist' | 'rival' | 'chief' */, Map<String,int> agenda /* tag → −3..3 */, List<PriceDef> prices /* candidates, one rolled */, List<String> fears /* 'voters' | 'donor' | 'secret' */, bool incorruptible, int patience, List<String> namePool, List<String> bioPool }`
- `PriceDef { String kind /* 'cutClauseTag' | 'addClauseTag' | 'rider' | 'money' | 'publicSupport' */, String? tag, String? riderClauseId, int? amount, int? threshold }`
- `ClauseDef { id, title, text, Map<Stat,double> effects, Map<String,int> tags /* tag → −3..3 */, int budgetCost, bool isRider, String? crisisTag }`
- `BillTemplate { id, title, String sponsor /* 'player' | 'rival' | 'crisis' */, List<String> clausePool, int minClauses /* ≥1 */, int maxClauses /* ≤5 */, int publicSupport, String? requiresEventTag }`
- `EventDef { id, title, text, double baseWeight, Map<Stat,double> weightIfBelow, Map<Stat,double> weightIfAbove /* stat threshold → ×2 weight */, Map<Stat,double> statEffects, int opinionDelta, String? crisisTag, String? spawnsBillTemplateId }`
- `DonorDef { id, archetypeId, int amount, bool strings, bool dirty, String? demandTag }`
- `CampaignDef { id, title, int cost, int opinionDelta, int billSupportDelta }`
- `CodexEntry { id, title, body, List<String> sources /* ≥2 */, String trigger /* LogKind name */, bool reviewed }`
- `LineBank { Map<String, List<String>> lines /* outcomeKey → templates with {name} {clause} {amount} slots */, Map<String, Map<String, List<String>>> archetypeOverrides }`
- `Tunables` — one Freezed class with every number named in Tasks 5–9, defaults in the table below; loaded from `tunables.json`.
- `ContentPack { List<Archetype> archetypes; List<ClauseDef> clauses; List<BillTemplate> bills; List<EventDef> events; List<DonorDef> donors; List<CampaignDef> campaigns; List<CodexEntry> codex; LineBank lines; Tunables tunables; WorldStats tier1Start; WorldStats tier1Target; /* lookup helpers */ ClauseDef clause(String id); Archetype archetype(String id); ... }`
- `ContentPack parseContent(Map<String, String> filesByName)` (pure; file names: `archetypes.json`, `clauses.json`, `bills.json`, `events.json`, `donors.json`, `campaigns.json`, `codex.json`, `lines.json`, `tunables.json`, `world.json`).
- `List<String> validateContent(ContentPack p)` — returns human-readable problems; empty = valid.
- `const outcomeKeys = [...]` — every key Task 6–9 emit (listed in Task 6); validator checks each has ≥1 line.

**Default tunables (starting values, `tunables.json`):**

| Name | Value | Name | Value |
|---|---|---|---|
| actionsPerWeek | 3 | weeksTier1 | 4 |
| maxExchanges | 6 | leanPerTagPoint | 6 |
| trustToLeanDivisor | 10 | priceMetBonus | 40 |
| favourPromisedLean | 25 | favourCalledLean | 50 |
| appealGood / appealBad | 8 / −4 | appealBackfireChance | 0.3 |
| rapportTrust | 5 | voterFearFactor | 0.6 |
| crisisClauseBonus | 15 | strongStep | 40 |
| leanStep | 10 | moneySmall / moneyLarge | 5 / 15 |
| heatMoneySmall / heatMoneyLarge | 10 / 20 | heatRider | 5 |
| heatIncorruptibleRefusal | 15 | heatDecayPerWeek | 5 |
| journalistBase | 0.0 | journalistPerHeat | 0.006 |
| journalistMax | 0.6 | journalistHeatFloor | 20 |
| scandalOpinionPerSeverity | 8 | scandalHeatRelief | 20 |
| disgraceSeverity | 8 | brokenPromiseTrust | −40 |
| electionOpinionFactor | 0.6 | electionMoneyDivisor | 2 |
| electionMoneyCap | 10 | endorsementPoints | 3 |
| scandalElectionPenalty | 4 | populistJobsBelow | 50 |
| populistCostAbove | 60 | populistPenalty | 6 |
| electionNoise | 3 | endorsementTrust | 30 |
| startMoney | 5 | startOpinion | 50 |

- [ ] **Step 1: Write failing tests:** `parses the fixture pack`, `validator passes the fixture pack`, `validator reports dangling references` (bill template with clause id `nope` ⇒ problem mentions `nope`; event spawning unknown bill; outcome key with no lines), `validator rejects codex entries with fewer than 2 sources`, `validator rejects minClauses < 1 or maxClauses > 5`.
- [ ] **Step 2: Run** `fvm flutter test test/sim/content_test.dart` → FAIL.
- [ ] **Step 3: Implement**; build_runner.
- [ ] **Step 4: Run** → PASS.
- [ ] **Step 5: Commit** `feat(sim): content models, tunables, loader and validator`.

### Task 4: Career state and run generation

**Files:**
- Create: `lib/sim/model/career.dart`, `lib/sim/rules/run_generator.dart`
- Test: `test/sim/run_generator_test.dart`

**Interfaces — Produces** (Freezed + JSON):
- `SimCharacter { id, archetypeId, name, bio, role, Map<String,int> agenda, PriceDef price, String fear, bool incorruptible, int trust, int patienceMax }`
- `Bill { id, templateId, title, sponsor, List<String> clauseIds, List<String> riderClauseIds, int publicSupport, Map<String,int> leanShift /* charId → accumulated meeting shift this week */, Set<String> priceMetFor }`
- `Iou { id, creditorId, debtorId /* 'player' or char id */, String? demandTag, bool calledIn }`
- `Evidence { id, String kind /* LogKind name */, String? characterId, int severity /* 1..3 */, int week, bool published }`
- `Scandal { evidenceId, int severity, int week }`
- `Resources { int money, int publicOpinion, int heat }`
- `Knowledge { bool priceKnown, bool fearKnown, int leanKnownWeek /* −1 = never */ }`
- `MeetingState { characterId, int exchanges, int patience, List<Exchange> transcript, bool probedOnce, Set<String> movesUsed }`; `Exchange { Move move, String outcomeKey, String line, Map<String,int> deltas }`
- `enum WeekPhase { briefing, actions, meeting, vote, recap, election, ended }`
- `enum Ending { promoted, votedOut, disgraced }`
- `LogEntry { LogKind kind, int week, String? characterId, String? billId, Map<String,Object?> data }`; `enum LogKind { billPassed, billFailed, riderAdded, clauseCut, favourPromised, favourCalledIn, favourBroken, moneyOffered, moneyRefused, donorStrings, dirtyDonation, wentPublic, scandalPublished, crisis, electionWon, electionLost, disgraced }`
- `CareerState { int schemaVersion, int seed, int rngState, int tier, int week, WeekPhase phase, int actionsLeft, String backgroundId, List<SimCharacter> characters, String playerId, String rivalId, String chiefId, String journalistId, List<String> billSchedule /* templateIds for weeks 1..4 */, Bill? currentBill, List<Bill> passedBills, List<Bill> failedBills, WorldStats worldStart, WorldStats world, WorldStats worldTarget, Resources resources, List<Iou> ious, List<Evidence> evidence, List<Scandal> scandals, Set<String> endorsements, Map<String,Knowledge> knowledge, MeetingState? meeting, String? currentEventId, String? crisisTag, Map<String,bool>? playerVote, List<LogEntry> log, Ending? ending, double? finalScore, List<String> codexUnlocked }`
- `CareerState generateCareer({required ContentPack content, required int seed, String backgroundId = 'activist'})`: draws 4 council members (distinct councillor archetypes, one of them flagged as the rival), the chief, the journalist, and one character per donor in content; rolls each character's price from its archetype's `prices`, fear from `fears`, name from `namePool`, bio from `bioPool`; schedule: week 1 player, week 2 rival, week 3 crisis-or-player (crisis if an event set `crisisTag` that week, else player), week 4 player; `phase = briefing`, `week = 1`, `actionsLeft = actionsPerWeek`, resources from tunables, world from `tier1Start`/`tier1Target`.

- [ ] **Step 1: Write failing tests (use fixture pack):** `same seed same career` (`==`), `different seeds differ in cast`, `council has 5 voters including player and rival`, `every character's price comes from its archetype`, `career JSON round-trips` (`CareerState.fromJson(jsonDecode(jsonEncode(s.toJson()))) == s` **and** `CareerState.fromJson(s.toJson()) == s` without encoding, guarding `explicit_to_json`).
- [ ] **Step 2: Run** `fvm flutter test test/sim/run_generator_test.dart` → FAIL.
- [ ] **Step 3: Implement**; build_runner (ensure `build.yaml` keeps `explicit_to_json: true`).
- [ ] **Step 4: Run** → PASS.
- [ ] **Step 5: Commit** `feat(sim): career state and seeded run generation`.

### Task 5: Lean and the vote

**Files:**
- Create: `lib/sim/rules/lean.dart`, `lib/sim/rules/vote.dart`
- Test: `test/sim/lean_test.dart`, `test/sim/vote_test.dart`

**Interfaces — Produces:**
- `int computeLean(CareerState s, ContentPack c, String characterId)` → clamped −100..100 = Σ over bill clauses (incl. riders) of Σ_tag `agenda[tag] × clause.tags[tag] × leanPerTagPoint` + `trust ~/ trustToLeanDivisor` + (`priceMetBonus` if `bill.priceMetFor` contains id) + `bill.leanShift[id]` + (if fear == 'voters': `((bill.publicSupport − 50) × voterFearFactor).round()`) + (`crisisClauseBonus` × number of bill clauses whose `crisisTag == s.crisisTag`, applied only to characters whose agenda has `nature` ≥ 0).
- `enum LeanStep { strongNo, leanNo, undecided, leanYes, strongYes }`; `LeanStep stepOf(int lean, Tunables t)` (≤ −strongStep, ≤ −leanStep, < leanStep, < strongStep, else).
- `LeanStep? visibleStep(CareerState s, ContentPack c, String id)` → exact step if `knowledge[id].leanKnownWeek == s.week`, else `null` (UI shows "?").
- `LeanStep estimatedStep(CareerState s, ContentPack c, String id)` → step from the agenda×clause term only (the "public profile" guess).
- `({Map<String,bool> votes, bool passed}) tallyVote(CareerState s, ContentPack c, {required bool playerYes})` → each non-player council member votes yes iff `computeLean > 0`; passes iff yes ≥ 3.

- [ ] **Step 1: Failing tests:** `agenda matching clauses leans yes`, `price met adds priceMetBonus`, `voter-fearing character follows public support`, `crisis bonus only applies to matching clauses`, `lean clamps to ±100`, `step thresholds at ±10 and ±40`, `zero lean votes no`, `3 of 5 passes, 2 of 5 fails`, `visibleStep is null until learned this week`.
- [ ] **Step 2:** `fvm flutter test test/sim/lean_test.dart test/sim/vote_test.dart` → FAIL.
- [ ] **Step 3: Implement.**
- [ ] **Step 4:** → PASS.
- [ ] **Step 5: Commit** `feat(sim): lean computation and vote tally`.

### Task 6: Meetings — moves, patience, lines

**Files:**
- Create: `lib/sim/model/move.dart`, `lib/sim/rules/meeting.dart`, `lib/sim/rules/lines.dart`
- Test: `test/sim/meeting_test.dart`

**Interfaces — Produces:**
- `@freezed sealed class Move` with cases: `Move.appeal()`, `Move.rapport()`, `Move.probe()`, `Move.cutClause(String clauseId)`, `Move.addClause(String clauseId)`, `Move.offerRider(String clauseId)`, `Move.promiseFavour()`, `Move.callInFavour(String iouId)`, `Move.offerMoney(String size /* 'small' | 'large' */)`, `Move.askSupport()`, `Move.leave()`, `Move.outOfLine()`. JSON-serialisable (union key `type`).
- `List<Move> legalMoves(CareerState s, ContentPack c)` (requires `s.meeting != null`): `cutClause` only for clauses on the bill while bill has > 1 non-rider clause; `addClause` only for pool clauses not on the bill while bill has < 5 clauses; `offerRider` only if the character's price kind is `rider`; `callInFavour` only for uncalled IOUs with creditor `player` and debtor this character; `offerMoney` only if money ≥ the size's amount; `askSupport` only if not already endorsed; `leave` always.
- `({CareerState state, Exchange exchange}) applyMove(CareerState s, ContentPack c, Move m)` — resolves effects (below), appends the exchange, decrements patience (−1 for a repeated move type or a `bad` outcome, −2 for `outOfLine`), ends the meeting (sets `meeting = null`, `phase = actions`) when patience ≤ 0, exchanges reach `maxExchanges`, or move is `leave`. Sets `knowledge[id].leanKnownWeek = week` on the first exchange.
- **Outcome keys** (the full list, also `outcomeKeys` in Task 3): `appeal_good`, `appeal_bad`, `rapport_good`, `rapport_tired`, `probe_price`, `probe_fear`, `probe_refused`, `cut_pleased`, `cut_neutral`, `add_pleased`, `add_neutral`, `rider_accepted`, `favour_promised`, `favour_called`, `money_accepted`, `money_refused`, `support_given`, `support_refused`, `leave`, `out_of_line`, `patience_out`, `iou_called_on_player`, `promise_kept`, `promise_broken`, `donation_taken`, `public_campaign`, `scandal_headline`, `event_news`.
- Move effects (all numbers from Tunables):
  - appeal: if the character's highest-weight agenda tag has positive net weight across bill clauses ⇒ `appeal_good`, leanShift += appealGood; else `appeal_bad` with `appealBackfireChance` of leanShift += appealBad (otherwise no change).
  - rapport: first use per meeting ⇒ trust += rapportTrust (`rapport_good`); repeats ⇒ `rapport_tired`.
  - probe: first ⇒ reveal price (`probe_price`); second ⇒ reveal fear if trust ≥ 0 (`probe_fear`) else `probe_refused`.
  - cutClause / addClause: edit `currentBill.clauseIds` (affects everyone); if the price is `cutClauseTag`/`addClauseTag` and the clause has that tag ≠ 0, add to `priceMetFor` (`cut_pleased`/`add_pleased`), else `*_neutral`. Log `clauseCut`.
  - offerRider: add the price's `riderClauseId` to `riderClauseIds`, money −= its budgetCost (min 0), heat += heatRider, evidence severity 1, priceMetFor += id; log `riderAdded`.
  - promiseFavour: leanShift += favourPromisedLean; new `Iou(creditor: id, debtor: 'player', demandTag: highest agenda tag)`; log `favourPromised`.
  - callInFavour: leanShift += favourCalledLean; IOU `calledIn = true`; log `favourCalledIn`.
  - offerMoney: money −= amount; if `incorruptible` ⇒ `money_refused`, money refunded, trust −30, heat += heatIncorruptibleRefusal, evidence severity 3, log `moneyRefused`; else if price kind `money` and amount ≥ price.amount ⇒ priceMetFor += id, else leanShift += 10 for large only; heat += heatMoneySmall/Large; evidence severity 2 (small) / 3 (large); log `moneyOffered`.
  - askSupport: trust ≥ endorsementTrust ⇒ add to `endorsements` (`support_given`), else `support_refused`.
- `String renderLine(LineBank bank, String archetypeId, String outcomeKey, Map<String,String> slots, SimRng rng)` — archetype override list if present, else generic; fills `{name}`, `{clause}`, `{amount}`.

- [ ] **Step 1: Failing tests:** one test per move effect above (e.g. `cutting a clause edits the bill for everyone`, `incorruptible refuses money and heats up`, `promising a favour creates an IOU owed by the player`), plus `cannot cut the last clause` (legalMoves excludes cutClause when 1 non-rider clause remains), `cannot add a sixth clause`, `repeated move costs patience`, `meeting ends at patience 0`, `meeting ends after maxExchanges`, `first exchange reveals this week's lean`, `renderLine prefers archetype override`.
- [ ] **Step 2:** `fvm flutter test test/sim/meeting_test.dart` → FAIL.
- [ ] **Step 3: Implement.**
- [ ] **Step 4:** → PASS.
- [ ] **Step 5: Commit** `feat(sim): meetings with moves, patience and line bank`.

### Task 7: Fundraise, go public, IOUs called on the player

**Files:**
- Create: `lib/sim/rules/actions.dart`
- Test: `test/sim/actions_test.dart`

**Interfaces — Produces:**
- `CareerState fundraise(CareerState s, ContentPack c, String donorId)` — money += amount; if `strings`: new `Iou(creditor: donor char id, debtor: 'player', demandTag)` + log `donorStrings`; if `dirty`: heat += 10, evidence severity 2, log `dirtyDonation`. One action.
- `CareerState goPublic(CareerState s, ContentPack c, String campaignId)` — requires money ≥ cost; money −= cost; opinion += opinionDelta (clamped); `currentBill.publicSupport` += billSupportDelta (clamped 0..100); log `wentPublic`. One action.
- `Iou? demandForBill(CareerState s, ContentPack c)` — at vote phase: the first uncalled IOU owed by the player whose `demandTag` has non-zero weight in the current bill; the creditor demands the player vote for the bill if the bill's net weight on that tag is positive, otherwise against.
- `CareerState resolvePlayerVote(CareerState s, ContentPack c, bool playerYes)` — if a demand exists: matching ⇒ IOU `calledIn = true`, log `promiseKept`; not matching ⇒ creditor trust += brokenPromiseTrust, IOU `calledIn = true`, log `favourBroken`, and if the creditor is a donor, opinion −5.

- [ ] **Step 1: Failing tests:** `fundraising adds money and strings`, `dirty donation adds heat and evidence`, `go public needs money`, `go public raises bill support and opinion`, `donor calls in IOU on a matching bill`, `breaking a promise costs trust`, `keeping a promise clears the IOU`.
- [ ] **Step 2:** `fvm flutter test test/sim/actions_test.dart` → FAIL.
- [ ] **Step 3: Implement.**
- [ ] **Step 4:** → PASS.
- [ ] **Step 5: Commit** `feat(sim): fundraising, going public and promises called in`.

### Task 8: Events, heat, journalist, scandals

**Files:**
- Create: `lib/sim/rules/events.dart`, `lib/sim/rules/journalist.dart`
- Test: `test/sim/events_test.dart`, `test/sim/journalist_test.dart`

**Interfaces — Produces:**
- `CareerState drawWeekEvent(CareerState s, ContentPack c)` — weighted pick (`SimRng.weighted`) over events: weight = baseWeight × 2 for each stat condition met; applies statEffects and opinionDelta; sets `currentEventId`, `crisisTag` (null if none); if `spawnsBillTemplateId` and the week's schedule slot is `crisis`, that template becomes the week's bill; logs `crisis` when crisisTag ≠ null. Events don't repeat within a career.
- `CareerState journalistRoll(CareerState s, ContentPack c)` — at week end: heat −= heatDecayPerWeek (min 0) first; chance = heat < journalistHeatFloor ? 0 : min(journalistMax, journalistBase + heat × journalistPerHeat); on hit publish the highest-severity unpublished evidence: `Scandal`, opinion −= severity × scandalOpinionPerSeverity, heat −= scandalHeatRelief, trust −15 with every `incorruptible` character; log `scandalPublished`; if Σ published severity ≥ disgraceSeverity ⇒ `ending = disgraced`, `phase = ended`, log `disgraced`.

- [ ] **Step 1: Failing tests:** `bad air raises heatwave weight` (seeded count over 1k draws with a fixture), `events don't repeat`, `crisis event spawns the crisis bill in a crisis slot`, `no publication below the heat floor`, `publishes the most severe evidence first`, `disgrace at threshold ends the career`, `resources stay in range under stacked scandals` (5 forced publications: opinion ≥ 0, heat ≥ 0).
- [ ] **Step 2:** `fvm flutter test test/sim/events_test.dart test/sim/journalist_test.dart` → FAIL.
- [ ] **Step 3: Implement.**
- [ ] **Step 4:** → PASS.
- [ ] **Step 5: Commit** `feat(sim): weekly events, crises, heat and the journalist`.

### Task 9: The reducer — week loop, election, endings, Codex

**Files:**
- Create: `lib/sim/model/action.dart`, `lib/sim/engine.dart`, `lib/sim/rules/election.dart`, `lib/sim/rules/codex.dart`
- Test: `test/sim/engine_test.dart`, `test/sim/election_test.dart`

**Interfaces — Consumes:** Tasks 4–8. **Produces:**
- `@freezed sealed class PlayerAction`: `startWeek()` (briefing → actions: draws event, sets the bill from the schedule), `meet(String characterId)`, `move(Move move)`, `fundraise(String donorId)`, `goPublic(String campaignId)`, `toVote()` (actions → vote; allowed any time in actions phase, even with actions left), `castVote(bool yes)` (vote → recap: resolves player vote, tallies, applies passed bill's clause effects to `world`, logs billPassed/billFailed, journalist roll), `nextWeek()` (recap → briefing of week+1, or → election after week `weeksTier1`), `holdElection()` (election → ended).
- `class IllegalAction implements Exception`.
- `CareerState reduce(CareerState s, ContentPack c, PlayerAction a)` — throws `IllegalAction` if `a` ∉ `legalActions(s, c)` (by equality); `meet`/`fundraise`/`goPublic` cost 1 action; when `actionsLeft == 0` in actions phase only `toVote` remains.
- `List<PlayerAction> legalActions(CareerState s, ContentPack c)` — empty iff `phase == ended`.
- `({double share, Map<String,double> breakdown}) electionResult(CareerState s, ContentPack c)` — share = 50 + (opinion − 50) × electionOpinionFactor + min(money / electionMoneyDivisor, electionMoneyCap) + endorsements × endorsementPoints − scandals × scandalElectionPenalty − (populist ? populistPenalty : 0) + rng noise in ±electionNoise; populist iff jobs < populistJobsBelow or costOfLiving > populistCostAbove. ≥ 50 ⇒ `promoted` (log electionWon) else `votedOut` (log electionLost). Sets `finalScore = worldFixed(...)`, money → 0.
- `List<String> unlockCodex(CareerState s, ContentPack c)` — ids of entries whose `trigger` LogKind appears in `s.log`; applied when the career ends (into `codexUnlocked`), for every ending.

- [ ] **Step 1: Failing tests:** `full scripted career reaches an ending` (fixture, seed 1: startWeek, meet, moves, toVote, castVote, nextWeek … holdElection ⇒ `ending != null`, `finalScore != null`), `illegal action throws`, `actions run out then only toVote`, `passed bill changes the world`, `deterministic replay` (record actions from a random legal-action walk with seed 7; replay on a fresh career ⇒ `==`), `legalActions never empty until career ends` (500 random walks, seeds 0..499, each step picks `rng.pick(legalActions)`; assert non-empty until `ended`, and every walk ends within 400 steps), `election breakdown sums to share`, `populist challenger appears when jobs fall`, `codex unlocks on every ending including disgrace`.
- [ ] **Step 2:** `fvm flutter test test/sim/engine_test.dart test/sim/election_test.dart` → FAIL.
- [ ] **Step 3: Implement.**
- [ ] **Step 4:** → PASS; then `fvm flutter test test/sim` → all PASS.
- [ ] **Step 5: Commit** `feat(sim): career reducer, election, endings and codex unlocks`.

### Task 10: Persistence and providers

**Files:**
- Create: `lib/game/save_repository.dart`, `lib/game/profile.dart`, `lib/game/providers.dart`
- Test: `test/game/save_test.dart`, `test/game/career_notifier_test.dart`

**Interfaces — Produces:**
- `abstract class SaveStore { Future<String?> read(String name); Future<void> write(String name, String data); Future<void> delete(String name); }`; `FileSaveStore(Directory dir)` (writes via temp file + rename) and `MemorySaveStore` for tests.
- `class SaveRepository { SaveRepository(SaveStore store); Future<CareerState?> loadCareer(); Future<void> saveCareer(CareerState s); Future<void> clearCareer(); Future<Profile> loadProfile(); Future<void> saveProfile(Profile p); }` — files `career.json`, `profile.json`; a career with unknown `schemaVersion` or corrupt JSON loads as `null` (never crashes).
- `@freezed Profile { int schemaVersion, Set<String> codexUnlocked, Set<String> endingsReached, int careersPlayed }`.
- Providers (Riverpod 3 codegen, `keepAlive: true`): `contentPackProvider` (Future: loads `assets/content/*.json` via `rootBundle`, runs `validateContent`, throws on problems in debug), `saveRepositoryProvider` (overridable in tests), `profileProvider` (AsyncNotifier<Profile>), `careerProvider` (AsyncNotifier<CareerState?> with `Future<void> newCareer({int? seed, String backgroundId})`, `Future<void> dispatch(PlayerAction a)`, `Future<void> abandon()`). `dispatch` calls `reduce`, then saves the career after every action (cheap, small JSON) and, when `ending` is set, merges `codexUnlocked`/ending into the profile and clears the career file.

- [ ] **Step 1: Failing tests:** `career save/load round-trips`, `resume mid-meeting restores identical state` (dispatch to a meeting with 2 exchanges, new container with same store ⇒ state `==`), `corrupt career file loads as null`, `ending merges codex into profile and clears career`.
- [ ] **Step 2:** `fvm flutter test test/game` → FAIL.
- [ ] **Step 3: Implement.** Use `getApplicationSupportDirectory()` in the real store.
- [ ] **Step 4:** → PASS.
- [ ] **Step 5: Commit** `feat(game): local saves, profile and career providers`.

### Task 11: Greybox screens

**Files:**
- Create: `lib/ui/career/career_screen.dart` (switches on `phase`), `lib/ui/career/briefing_view.dart`, `lib/ui/career/hub_view.dart` (world stats, week, actions left, resources, heat band, vote board with `visibleStep ?? '?'` plus estimate, news card, action buttons), `lib/ui/career/bill_sheet.dart` (clauses with effects and tags, projected impact, projected votes), `lib/ui/career/meeting_view.dart` (transcript, move chips from `legalMoves`, clause pickers for cut/add, change feedback row after each exchange showing lean step / trust / heat / IOU deltas), `lib/ui/career/fundraise_sheet.dart`, `lib/ui/career/go_public_sheet.dart`, `lib/ui/career/vote_view.dart` (player choice + demand warning from `demandForBill`, then roll call one name at a time), `lib/ui/career/recap_view.dart`, `lib/ui/career/election_view.dart` (breakdown count-up), `lib/ui/career/ending_view.dart` (ending, score, deals that mattered from `log`, unlocked Codex), `lib/ui/codex/codex_screen.dart`, `lib/ui/new_career/new_career_screen.dart` (background: only Activist in M1). Modify `menu_content.dart` (wire New career / Continue (disabled when no save) / Codex).
- Test: `test/ui/career_flow_test.dart`

Layout: plain Flutter widgets, Material 3 defaults, existing fonts; portrait on iPhone (`SystemChrome.setPreferredOrientations` on iOS phones), landscape-friendly two-column hub when width ≥ 900. No final styling.

- [ ] **Step 1: Failing widget tests** (with `MemorySaveStore` and the fixture content pack overridden): `new career shows the briefing`, `meeting chip shows a reply line and a change row`, `vote shows roll call and recap`, `continue resumes a saved career`.
- [ ] **Step 2:** `fvm flutter test test/ui` → FAIL.
- [ ] **Step 3: Implement.**
- [ ] **Step 4:** → PASS.
- [ ] **Step 5: Commit** `feat(ui): greybox career screens`.

### Task 12: Tier 1 content

**Files:**
- Create: `assets/content/{archetypes,clauses,bills,events,donors,campaigns,codex,lines,tunables,world}.json`; add `assets/content/` to `pubspec.yaml`.
- Test: `test/content/real_content_test.dart`

Content minimums (spec §9): 10 councillor-capable archetypes (+ chief, journalist, rival variants), 30 clauses (incl. ≥ 6 riders, ≥ 6 with `crisisTag`), 8 bill templates (≥ 3 player, ≥ 2 rival, ≥ 2 crisis), 12 events (≥ 4 crises), 6 donors (≥ 2 clean, ≥ 2 dirty, ≥ 3 with strings), 3 campaigns (town hall, flyers, local paper op-ed), 10 Codex entries, lines for every outcome key with ≥ 3 variants each and overrides for ≥ 4 archetypes. Agendas span pro-green, anti-tax, pro-jobs, pro-housing, pro-business and green-purist; at least one green-side character has a dirty price (anti-partisan rule). Codex: research each real-world parallel with web search, ≥ 2 sources (URLs) each, plain non-partisan summary ≤ 120 words, `reviewed: false`. World start emissions 70 / airWater 40 / nature 35 / jobs 60 / costOfLiving 50; target emissions 30 / airWater 80 / nature 75.

- [ ] **Step 1: Failing test:** `shipped content is valid and meets M1 minimums` (load real files via `parseContent`, `validateContent` empty, counts ≥ minimums above, every codex entry has ≥ 2 `http` sources).
- [ ] **Step 2:** `fvm flutter test test/content` → FAIL.
- [ ] **Step 3: Write the content.**
- [ ] **Step 4:** → PASS.
- [ ] **Step 5: Commit** `content: tier 1 town pack`.

### Task 13: Balance sweep tool

**Files:**
- Create: `tool/sim_sweep.dart` (CLI: `fvm dart run tool/sim_sweep.dart --careers 2000 --bot all`), `lib/sim/bots.dart` (bots in lib so tests can use them; pure Dart).
- Test: `test/sim/bots_test.dart`

**Interfaces — Produces:**
- `abstract class Bot { PlayerAction choose(CareerState s, ContentPack c, SimRng rng); }` with `RandomBot`, `CleanBot` (never offerMoney/offerRider/promiseFavour/dirty donors; probes, appeals, cuts clauses to price, goes public), `DirtyBot` (meets the cheapest-to-buy undecided voters with money/riders/favours, takes dirty donations), `OpportunistBot` (clean unless a vote is one short, then dirty). Bots only read information the player could know: `visibleStep`, `estimatedStep`, `knowledge`, revealed prices/fears.
- `SweepReport runSweep(ContentPack c, Bot Function() bot, int careers, int seedBase)` with ending distribution, mean/median finalScore, promotion rate, disgrace rate. The CLI prints one table per bot.
- **M1 acceptance bands** *(ruling: spec §6 targets are career-level and apply from M4; M1 tunes tier 1 so that)*: CleanBot promoted 30–60% with mean finalScore below DirtyBot's; DirtyBot disgraced ≥ 10%; RandomBot promoted < 25%. Tune `tunables.json` (not code) to hit them.

- [ ] **Step 1: Failing test:** `bots only use visible information` (a bot run with a career whose hidden prices are scrambled after the visible ones are fixed produces identical choices), `sweep of 200 careers per bot is within M1 bands` (real content).
- [ ] **Step 2:** `fvm flutter test test/sim/bots_test.dart` → FAIL.
- [ ] **Step 3: Implement**, run `fvm dart run tool/sim_sweep.dart --careers 2000 --bot all`, tune `tunables.json` until bands hold; keep the final table in the commit message.
- [ ] **Step 4:** → PASS; `fvm flutter test` → all PASS.
- [ ] **Step 5: Commit** `feat(tool): balance sweep and tier 1 tuning`.

### Task 14: Device check

- [ ] **Step 1:** `fvm flutter analyze` → 0 errors; `fvm flutter test` → all pass.
- [ ] **Step 2:** `fvm flutter build macos --debug`, `fvm flutter build ios --simulator --debug` → both `✓ Built`.
- [ ] **Step 3:** Launch on the iOS simulator and macOS; play one career to an ending with chips (screenshot the hub, a meeting and the ending into the scratchpad, inspect, then delete the screenshots). Note any blocker as a ledger ruling or a fix with its own failing test.
- [ ] **Step 4: Commit** any fixes; ledger the run.
