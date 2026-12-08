# M4: Meta and content — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Between careers, the profile remembers what you reached. Backgrounds with a perk and a flaw unlock from it. An endings gallery shows the titles you've earned, with the clean win as the rare top prize. The Codex grows to 30 sourced entries. Each tier's content pools reach about 3× the M1 minimums. The balance sweep meets the spec §6 targets for every background.

**Architecture:**
- **Backgrounds** are content (`backgrounds.json`). Each one is a fixed set of numeric effects, applied by a pure `applyBackground` after the cast is drawn. The background changes no rng draw. A few rules read the career's background effects: dig, go public and the journalist.
- **Profile progress** is recorded by pure functions in `lib/game/profile.dart` at two points: at promotion and at the end of a career. The profile gains `titlesReached` and `bestTier`, and older profiles are migrated.
- **Content growth** is JSON only. It is checked by the validator, by the content tests and by per-tier pool-size targets.
- **Screens.** The greybox UI gains a background picker, an endings gallery, and a Codex screen grouped by unlock state. A content-review export gives the owner one document to review.

**Tech Stack:** Flutter 3.50.1 (fvm), Dart 3.14, Riverpod 3 codegen, Freezed 3 + json_serializable.

**Spec:** `docs/superpowers/specs/2026-12-04-game-redesign-design.md`. M4 is the §9 fourth bullet. Rules come from §4.10 (endings), §4.12 (between careers), §6 (balance), §7 (screens: New career, Codex, Endings gallery, Settings reset profile) and §9a (content writing and review).

**Branch:** `feat/m4-meta`, from `main` @ b52847d (M1–M3 merged).

## Global Constraints

- **Commands and purity.** Use `fvm flutter` / `fvm dart` for everything. Run `fvm dart run build_runner build -d` after any Freezed or Riverpod change. `lib/sim/**` and `lib/dialogue/**` stay pure, as `test/sim/purity_test.dart` checks.
- **Game numbers.** Every game number lives in content JSON: `tunables.json`, or `backgrounds.json` for background effects. No balance literals go in `lib/sim/rules/`.
- **Determinism.** The same content, seed, background and action list must give an identical `CareerState`.
  - The background never consumes rng.
  - The same seed with different backgrounds gives the same cast, bills and events.
- **Saves stay additive.** Every new `CareerState` or `Profile` field has a default.
  - `Profile.schemaVersion` goes 1 → 2, with a migration function.
  - Career saves keep schemaVersion 1.
  - An M1–M3 profile and an M3 career in progress must both load.
- **Endings** (spec §4.10). The titles are `cleanWin`, `fixer`, `kingmaker`, `saint`, `survivor`, `votedOut` and `disgraced`. The clean win is the rare top prize.
- **Backgrounds** (spec §4.12). There are four: activist (available from the start), lawyer, business heir and journalist. Each has one perk and one flaw. The others unlock by reaching tiers or endings.
- **Content targets per tier.** These are about 3× the M1 minimums in spec §9, and are checked by a test in Task 6:

  | Pool | Tier 1 | Tier 2 | Tier 3 |
  |---|---|---|---|
  | Archetypes (all roles) | 30 | 30 | 30 |
  | Clauses (riders included) | 90 | 90 | 90 |
  | Bills | 24 | 24 | 24 |
  | Events | 36 | 36 | 36 |
  | Donors | 18 | 18 | 18 |
  | Secrets | n/a (tier 1 never digs) | 24 | 24 |
  | Debate questions | n/a | n/a | 30 |

  The Codex has **30 entries in total**. The Codex is not tiered, and the owner reviews every entry, so it is not counted per tier.
- **Content rules** (spec §1 anti-goals, §9a).
  - Content is fictional. There is no lecturing and no partisan framing; parties are fictional, and neither of them is "the green one".
  - Green policies have real losers.
  - Every new Codex entry cites at least 2 real sources, found by searching online and fetched to check they exist. Entries carry `reviewed: false`.
- **New characters.**
  - `namePool` entries carry voice tags, and each pool is balanced to within one.
  - Full names and surnames are unique across archetypes, except a family inside one archetype; `real_content_test` checks this.
  - Bios are pronoun-neutral.
  - `voiceStyle` is ≤ 80 characters and keeps the character's flaw.
  - Every new archetype gets the `lines.json` overrides that its role's existing archetypes have.
- **Voice.** Every content word passes `test/voice/content_coverage_test.dart`. Rebuild the dictionary with `python3 tool/voice/build_dictionary.py --downloads <scratch>` (espeak-ng is at `/opt/homebrew/bin/espeak-ng`). Commit the regenerated `assets/voice/en_gb_rp.dict.gz` and `test/voice/fixtures/*` together with the content that needed them.
- **Balance** (spec §6). The targets must hold for **every background** in the three-tier sweep:
  - clean won 2–8%;
  - dirty completed 30–50%;
  - dirty disgraced ≥ 25%;
  - random completed < 2%.

  At `--max-tier 1`, the M1 tier-1 bands must hold for the activist:
  - clean promoted 30–60%;
  - clean score < dirty score;
  - dirty disgraced ≥ 10%;
  - random promoted < 25%.
- **Device checks.** Never deploy to a phone; the owner runs device checks. Device tests run on macOS only.

## Review Focus

- **An M3-era profile loads and keeps what it earned.** A profile with `endingsReached: {"completed","votedOut"}` and no new fields migrates to `bestTier: 3`, with `titlesReached` holding `votedOut`. The lawyer and journalist backgrounds become unlocked. Test in Task 1: `m3 profile migrates without losing unlocks`.
- **A career saved before M4 resumes.** An M3 career in progress resumes, and its rules use the activist effects. An unknown `backgroundId` falls back to the activist instead of throwing. Test in Task 2: `pre-M4 career resumes with activist effects`.
- **Backgrounds don't shift the run.** The same seed with each of the four backgrounds gives identical character ids, names, prices, the bill schedule and the first event. Test in Task 2: `background never changes the draw`.
- **Progress survives abandoning a career.** Reaching tier 2 and then abandoning the career still sets `bestTier` to 2, because it is recorded at promotion. An ending is counted exactly once, even if the app is killed right after the ending is saved. Tests in Task 1 (`bestTier recorded at promotion`) and Task 3 (`ending counted once across a restart`).
- **Every Codex entry can be unlocked, and the bigger pools have no dead ends.**
  - In a sweep of all bots × all backgrounds × 200 seeds, every Codex entry unlocks at least once.
  - Every bill can reach Yes, and every price is satisfiable.
  - Tests in Task 6 (`every codex entry is reachable`) and in the existing content tests, which run over the larger pools.

---

### Task 1: Ending titles and profile progress

**Files:**
- Modify: `lib/sim/rules/ending.dart`, `lib/game/profile.dart`, `lib/game/providers.dart`, `assets/content/tunables.json` (and the fixture copy), `lib/sim/content/tunables.dart`
- Test: `test/sim/ending_test.dart`, `test/game/profile_test.dart`

**Interfaces:**
- Produces:
  - `EndingTitle.kingmaker`, with order `cleanWin, fixer, kingmaker, saint, survivor, votedOut, disgraced`.
  - `int favoursHeld(CareerState s)`: the number of IOUs with `debtorId != 'player'`, `creditorId == 'player'` and `!calledIn`.
  - New `Profile` fields: `@Default({}) Map<String,int> titlesReached`, `@Default(1) int bestTier`, `@Default(2) int schemaVersion`.
  - `Profile migrateProfile(Profile p)` maps a legacy `endingsReached` as follows: `completed` gives bestTier 3; `promoted` gives bestTier 2; `votedOut` and `disgraced` are copied into `titlesReached`, with count 1. It sets `schemaVersion: 2`.
  - `Profile recordPromotion(Profile p, CareerState next)` sets `bestTier = max(bestTier, next.tier)`.
  - `Profile recordEnding(Profile p, CareerState ended, ContentPack c)` adds the title count, the codex ids and `careersPlayed + 1`, and updates `bestTier`. `endingsReached` is kept for old saves.

- [ ] **Step 1: Write the failing tests.**
  - `kingmaker`: a completed career below `careerWinScore` with evidence severity above `cleanEvidenceMax` and `favoursHeld ≥ kingmakerFavours` (new tunable, 3) gets `kingmaker`. With 2 favours, the same career is `survivor`. A clean, low-score career with 3 favours is also `kingmaker`, because holding favours outranks saint.
  - `m3 profile migrates without losing unlocks` (see Review Focus).
  - `bestTier recorded at promotion`.
  - `recordEnding counts titles`: two `fixer` endings give `titlesReached['fixer'] == 2`.
- [ ] **Step 2: Run them.** `fvm flutter test test/sim/ending_test.dart test/game/profile_test.dart` should FAIL.
- [ ] **Step 3: Implement.**
  - Add `kingmaker` and `favoursHeld`, plus the `kingmakerFavours` tunable.
  - Add the profile functions.
  - In `ProfileNotifier`, load the profile through `migrateProfile`.
  - In `dispatchWithResult`, call `recordPromotion` when `next.tier != current.tier`, and save the profile before the career is saved. When the career ends, replace the inline `copyWith` with `recordEnding`.
  - Add `kingmaker` to every exhaustive switch over `EndingTitle`, which includes the greybox ending text.
- [ ] **Step 4: Run** `fvm flutter test`. Everything should PASS.
- [ ] **Step 5: Commit** with `feat(meta): kingmaker ending, profile titles and best tier`.

### Task 2: Backgrounds in the sim

**Files:**
- Create: `assets/content/backgrounds.json`, `lib/sim/rules/background.dart`
- Modify: `lib/sim/content/content.dart` (`BackgroundDef`, `ContentPack.backgrounds`, `background(id)`), `lib/sim/content/content_loader.dart` (`contentFileNames`), `lib/sim/content/validate.dart`, `lib/sim/model/career.dart` (`BackgroundEffects`), `lib/sim/rules/run_generator.dart`, `dig.dart`, `actions.dart` (goPublic), `journalist.dart`, plus the fixture content copy.
- Test: `test/sim/background_test.dart`, `test/sim/content_test.dart`

**Interfaces:**
- Produces:
  - `BackgroundDef { id, title, blurb, perk, flaw, BackgroundUnlock unlock, BackgroundEffects effects }`.
  - `BackgroundUnlock { kind: 'start'|'tier'|'title', int? tier, @Default([]) List<String> titles }`. A title unlock is met when any of the listed titles has been reached.
  - `BackgroundEffects`, a Freezed class stored as a value inside `BackgroundDef`, with every field defaulting to 0:
    - `int startMoney`, `int startOpinion`;
    - `int donorTrust`, `int journalistTrust`, `int rivalTrust`, `int councillorTrust`;
    - `double digChance`, `int goPublicOpinion`, `double publishChance`.
  - `BackgroundEffects effectsOf(CareerState s, ContentPack c)` returns `backgroundOr(c, s.backgroundId).effects`. Rules read effects only through this function, and the career stores only its `backgroundId`, which already exists.
  - `CareerState applyBackground(CareerState s, BackgroundDef b)`, which is pure and consumes no rng.
  - `BackgroundDef backgroundOr(ContentPack c, String id)`, which falls back to `activist`.

The starting effects are my calls; Task 7 tunes them. The perk/flaw wording follows spec §4.12.

| Background | Unlock | Perk | Flaw |
|---|---|---|---|
| activist | start | startOpinion +5, goPublicOpinion +1 | donorTrust −20 |
| lawyer | tier 2 | digChance +0.10, publishChance −0.05 | councillorTrust −10 ("seen as cold") |
| businessHeir | title: `fixer` or `kingmaker` | startMoney +10, journalistTrust +20 | startOpinion −5 ("born rich") |
| journalist | tier 3 | journalistTrust +30, goPublicOpinion +2 | rivalTrust −30 |

- [ ] **Step 1: Write the failing tests.**
  - `background never changes the draw` (Review Focus).
  - `pre-M4 career resumes with activist effects`: decode an M3 save fixture whose `backgroundId` is `activist`, then `reduce` a goPublic. The opinion gain includes the activist's `goPublicOpinion`. Start effects such as money and trust are not re-applied to a career already in progress. A save with an unknown `backgroundId` resolves to the activist instead of throwing.
  - Each effect has one assertion:
    - start money and opinion;
    - trust of donors, the journalist, the rival and councillors at generation;
    - dig chance +0.10;
    - goPublic opinion +N;
    - journalist publish chance −0.05, clamped at 0.
  - Validator tests:
    - an unknown effect key is rejected;
    - exactly one background has `kind: start`;
    - an unlock title must be an `EndingTitle` name;
    - an unlock tier must be 2 or 3.
- [ ] **Step 2: Run them.** They should FAIL.
- [ ] **Step 3: Implement.** `generateCareer` keeps its draw order unchanged, then returns `applyBackground(state, backgroundOr(c, backgroundId))`. Trust effects add to `Knowledge.trust` and are clamped to −100..100.
- [ ] **Step 4: Run** `fvm flutter test --exclude-tags slow`, then the slow balance test. If activist balance moved out of band, retune the activist numbers, not the tunables, and record them.
- [ ] **Step 5: Commit** with `feat(sim): backgrounds with perks and flaws`.

### Task 3: Background picker, endings gallery and reset profile

**Files:**
- Create: `lib/ui/gallery/endings_gallery_screen.dart`, `lib/game/unlocks.dart`
- Modify:
  - `lib/ui/new_career/new_career_screen.dart`
  - `lib/ui/screens/menu/menu.dart` (adds an "Endings" entry next to Codex)
  - `lib/ui/career/ending_view.dart` (adds a "New: <title>" marker the first time a title is reached, and "Unlocked: <background>" when this ending unlocks one)
  - `lib/ui/settings/…` (adds a reset-profile action with a confirm dialog that keeps the voice and mic settings)
- Test: `test/ui/new_career_test.dart`, `test/ui/gallery_test.dart`, `test/game/unlocks_test.dart`

**Interfaces:**
- Consumes: Task 1's `Profile` and Task 2's `BackgroundDef`.
- Produces:
  - `bool backgroundUnlocked(BackgroundDef b, Profile p)`.
  - `List<BackgroundDef> newlyUnlocked(Profile before, Profile after, ContentPack c)`.
  - `String endingTitleText(EndingTitle t)`, which moves out of greybox if it isn't there already, plus a one-line gallery description for each title.

- [ ] **Step 1: Write the failing tests.**
  - Unlock rules for each kind.
  - The new-career screen:
    - shows all four backgrounds, each with its perk and flaw;
    - locked backgrounds show their condition in words ("Reach the Regional Assembly", "Reach the Climate Committee", "End a career as the Fixer or the Kingmaker") and have no start button;
    - starting as the lawyer dispatches `newCareer(backgroundId: 'lawyer')`.
  - The gallery:
    - lists all 7 titles;
    - unreached titles show "???" plus their hint;
    - reached titles show their count;
    - the clean win is listed first, marked as the rarest.
  - `ending counted once across a restart`: save the profile at the ending, rebuild the container from the same stores, and the count is unchanged.
  - Reset profile clears progress and keeps `voicesOn` and `micOn`.
- [ ] **Step 2: Run them.** They should FAIL.
- [ ] **Step 3: Implement** in the greybox style. Never show numbers for heat. Background effects can show signed numbers, because they are start conditions and not heat.
- [ ] **Step 4: Run** `fvm flutter test`. Everything should PASS.
- [ ] **Step 5: Commit** with `feat(ui): background picker, endings gallery, reset profile`.

### Task 4: Codex structure and the owner review export

**Files:**
- Modify: `lib/sim/content/content.dart` (`CodexEntry.triggerTier`, nullable), `lib/sim/rules/codex.dart`, `lib/sim/content/validate.dart`, `lib/ui/codex/codex_screen.dart`, `lib/ui/career/ending_view.dart`
- Create: `tool/content_review.dart`
- Test: `test/sim/codex_test.dart`, `test/ui/codex_screen_test.dart`, `test/tool/content_review_test.dart`

**Interfaces:**
- Produces:
  - `CodexEntry.triggerTier`: when set, the trigger only counts when the log entry is from that tier.
  - Codex entries can also have a `trigger` of the form `ending:<EndingTitle>`, which unlocks at a career end with that title. `unlockCodex` gets the title passed in at the end of a career.
  - `tool/content_review.dart --out <file.md>` writes one markdown document for the owner's review:
    - every Codex entry: title, body, sources as links, trigger and reviewed flag;
    - a seeded sample of 12 archetypes (bio pool, voice style, lines);
    - 12 events and 6 secrets, spread over the tiers.

- [ ] **Step 1: Write the failing tests.**
  - `triggerTier` filtering.
  - An `ending:` trigger unlocks only with that title.
  - Validator checks:
    - `triggerTier` is in 1..3;
    - an `ending:` title exists;
    - every entry has at least 2 sources, and each source has an `http(s)` URL.
  - The Codex screen:
    - shows unlocked entries first;
    - shows a count "N of 30";
    - lists locked entries as "???" with a hint drawn from the trigger ("Cut a clause to unlock").
  - The export contains every codex id, and its sample is identical for the same seed.
- [ ] **Step 2: Run them.** They should FAIL.
- [ ] **Step 3: Implement.**
  - Write the hint wording for each trigger kind in one map, next to `logKindNames`.
  - Codex sources are stored as strings in the form "Title — URL", and the validator checks for the URL.
  - Migrate the 17 existing entries if needed.
- [ ] **Step 4: Run** `fvm flutter test`. Everything should PASS.
- [ ] **Step 5: Commit** with `feat(codex): tiered and ending triggers, owner review export`.

### Task 5: Codex content to 30 entries

**Files:**
- Modify: `assets/content/codex.json`, plus the voice dictionary and fixtures if new words appear.
- Test: existing content and voice tests.

- [ ] **Step 1:** Write 13 new entries, so there are 30 in total. Each one:
  - is a real-world parallel to something that can happen in play;
  - favours triggers no existing entry uses: `kingmaker`, `ending:cleanWin`, `ending:disgraced`, tier-specific `billPassed`/`billFailed`, `leaked`, `paidJournalist`, `draft`, `threatened` at tier 3, `whip`;
  - has a plain body of 120 words or fewer, with no moral and no "lesson";
  - has a balanced mix of countries and political sides across the set;
  - cites at least 2 sources, found with WebSearch and fetched to confirm each one exists and supports the claim. Record the fetch result in the task report.

  Also fix `kinnock_tape`'s unverified csmonitor source: replace it with a source you can fetch.
- [ ] **Step 2: Run** `fvm flutter test test/content test/voice`. If voice coverage fails, rebuild the dictionary and rerun.
- [ ] **Step 3: Commit** with `content(codex): 30 sourced entries`.

### Task 6: Content pools to the M4 targets

Split into three tasks, one per tier: **6a** tier 1, **6b** tier 2, **6c** tier 3. They run one after another, and each is reviewed separately. Each brings its tier to the targets table in Global Constraints.

**Files:** `assets/content/{archetypes,clauses,bills,events,donors,secrets,debate,lines}.json`, the voice dictionary and fixtures, and `test/content/real_content_test.dart`.

- [ ] **Step 1 (6a only):** Write the failing test `pool sizes meet the M4 targets`. It covers all tiers, and each later task makes its own tier pass. Also add `every codex entry is reachable`: a sweep of all 5 bots × 4 backgrounds × 200 seeds (tag `slow`) unlocks every entry at least once.
- [ ] **Step 2:** Write the tier's content.
  - **Archetypes:**
    - new chamber archetypes cover agendas on every side, with prices and fears from the existing kinds;
    - new donor archetypes come with their `donors.json` entries;
    - every new archetype gets lines overrides like its role's.
  - **Clauses:**
    - every clause has impact, pleases/angers tags and cost;
    - riders are labelled as pork;
    - green clauses have visible losers (jobs or cost of living).
  - **Bills:** a balanced mix of player, rival and crisis bills, each reaching Yes with available prices.
  - **Events:** weighted by stats; crisis events point at crisis bills.
  - **Secrets (6b, 6c):** severities 1–3, roughly a third each.
  - **Debate questions (6c):** cover every question tag; no question has a correct answer.
- [ ] **Step 3: Run** `fvm flutter test`, including the slow tests.
  - Rebuild the voice dictionary as needed.
  - If the balance sweep leaves a band, retune with tunables only, in this task. Record each before/after value.
  - The pool-size test may still fail for the later tiers only.
- [ ] **Step 4: Commit** with `content(tier N): pools to M4 targets`.

### Task 7: Balance across backgrounds

**Files:** `lib/sim/sweep.dart`, `tool/sim_sweep.dart`, `test/content/shipped_ranges_test.dart`, `assets/content/backgrounds.json`, `assets/content/tunables.json`

**Interfaces:**
- Produces:
  - `runSweep(..., String backgroundId)`.
  - The CLI takes `--background <id>|all`.
  - `SweepReport` adds title rates, `kingmaker` included, and codex unlock counts per id.

- [ ] **Step 1: Write the failing test.** `shipped_ranges_test` asserts the §6 targets for each of the 4 backgrounds, the M1 tier-1 bands for the activist, and that each background's title distribution reaches `kingmaker` in more than 0% of dirty or opportunist careers.
- [ ] **Step 2: Run it.** It should FAIL until the backgrounds are tuned.
- [ ] **Step 3: Tune.**
  - Change background effects first and tunables second.
  - Keep each perk and flaw recognisable, and never zero out a flaw.
  - Record every change in a before/after table in the report, along with the final 2,000-career tables for each background.
- [ ] **Step 4: Run** `fvm flutter test`. Everything should PASS.
- [ ] **Step 5: Commit** with `balance: backgrounds meet the §6 targets`.

### Task 8: Device playthrough and the owner review packet

**Files:** `integration_test/career_device_test.dart`, `docs/superpowers/content-review-m4.md` (generated), `docs/superpowers/plans/2026-12-08-m4-outcome.md` (written by the controller at the finish)

- [ ] **Step 1:** Extend `career_device_test` on macOS with the model off:
  - On a fresh MemorySaveStore profile, check that only the activist is startable.
  - Inject a profile with `bestTier: 3` and the fixer title, check that all four are startable, and start as the journalist.
  - Play the scripted seed to an ending, then open the gallery and the Codex.
  - Take screenshots of the picker, the ending, the gallery and the Codex.
- [ ] **Step 2: Run** `fvm flutter test integration_test/career_device_test.dart -d macos`. It should PASS. Afterwards, check that no app process is left running.
- [ ] **Step 3:** Run `fvm dart run tool/content_review.dart --out docs/superpowers/content-review-m4.md`. This is the M4 exit-criterion packet for the owner, who reviews every Codex entry and a sample of the writing.
- [ ] **Step 4: Run** `fvm flutter build macos --release`. It should print `✓ Built`.
- [ ] **Step 5: Commit** with `test: M4 device playthrough; owner content review packet`.
