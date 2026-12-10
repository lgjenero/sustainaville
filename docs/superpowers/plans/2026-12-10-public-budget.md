# Public Budget Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Passing the player's own bill costs public money, and the player chooses who pays: nobody, a tax, or a corporate deal.

**Architecture:** One new pure-Dart rules file, `lib/sim/rules/budget.dart`, owns the pot, the gate and what paying does; engine, lean and bots call it. The four taxes are JSON content (`funders.json`). `CareerState.pot` is nullable: null turns the whole feature off, which is how older saves and packs without places keep working.

**Tech Stack:** Flutter 3.50.1 via fvm, Riverpod 3, Freezed 3, `flutter_test`.

**Spec:** `docs/superpowers/specs/2026-12-10-public-budget-design.md`

## Global Constraints

- The sim (`lib/sim`) stays pure Dart and deterministic by seed. Nothing here may draw from `rngState`, so a seed keeps its cast, bills and events.
- Numbers are tunables or JSON content, starting at the spec's values.
- With `pot == null` nothing is charged, offered, gated or shown.
- Public money is shown as plain points, never `$k`. Riders keep costing campaign money.
- No text calls a choice wrong or lectures about tax. No real people, places or companies outside the Codex.
- After changing a Freezed class: `fvm dart run build_runner build --delete-conflicting-outputs`, commit the generated files, then `git checkout -- lib/game/providers.g.dart` unless a provider changed.
- Work on branch `feat/public-budget`. Never merge or push without asking. Device runs are macOS only, never a phone.
- Stage by path. Never stage, edit or revert the 12 pre-existing formatting-only changes: `integration_test/ai_measure_test.dart`, `integration_test/classifier_utterances.dart`, `lib/ai/gemma_llm.dart`, `lib/ui/widgets/app_{back_button,button,checkbox_button,profile_button,send_button,settings_button}.dart`, `test/game/ai_bootstrap_test.dart`, `test/ui/meeting_ai_test.dart`, `test/voice/model_install_test.dart`.
- Do not touch the root `env` file.
- Commit messages end with a blank line, then `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>` and `Claude-Session: https://claude.ai/code/session_01KUMkeyy4YBWh8Aj96JwmWN`.
- The shipped balance bands may fail from Task 1 until Task 4, and only those; each report names them.

## Review Focus

- **The bill's cost changes after a funder is picked** (a meeting adds a clause): the choice stays, and the gate is re-checked (Task 2).
- **No legal way forward:** a short bill at any pot, with no actions left, can always reach the vote (Task 2).
- **The player votes no on their own bill and it passes anyway:** the pot is charged and the funder's effects land, as with a site (Task 3).
- **A save made mid-week, before and after choosing a funder, and one from before this feature:** each loads and finishes (Tasks 2, 3).
- **The deal's donor has retired or was never met:** the headline, the debt and the ending still name them (Task 3).

## Files

| File | Responsibility |
|---|---|
| `lib/sim/rules/budget.dart` (new) | The pot, cost, gate, funders and their effects |
| `lib/sim/content/{content,content_loader,validate,tunables}.dart` | `FunderDef`, wealth, checks, numbers |
| `lib/sim/model/{career,action}.dart` | `pot`, `funderId`, log kinds, new actions |
| `lib/sim/engine.dart`, `rules/{lean,actions,promotion,run_generator,journalist}.dart` | Call the rules |
| `lib/sim/{bots,sweep}.dart`, `tool/sim_sweep.dart` | Who each bot makes pay; measurement |
| `assets/content/{funders,places,clauses,lines,codex}.json` and fixtures | Content |
| `lib/ui/career/funder_picker.dart` (new) and existing career views | Screens |
| `test/sim/budget_test.dart`, `test/ui/budget_ui_test.dart` (new) | Tests |

---

### Task 1: Prices and payers

**Files:** Modify `content.dart`, `content_loader.dart`, `validate.dart`, `tunables.dart`, `assets/content/{places,clauses}.json`. Create `assets/content/funders.json`, `test/fixtures/content/funders.json` (`[]`). Tests: `content_test.dart`, `real_content_test.dart`.

**Interfaces — produces:**
```dart
enum Wealth { poor, middling, wealthy }            // PlaceDef gains @Default(Wealth.middling) Wealth wealth
class FunderDef {                                  // ContentPack gains @Default([]) List<FunderDef> funders; FunderDef funder(String id)
  String id; String title; int raises;
  Map<Stat, double> effects; Map<String, int> tags;
  Map<Wealth, int> mood;                           // mood change per place of that wealth; absent = 0
  int opinion;                                     // public opinion change, <= 0
  bool cutsDonors;
  String? rebateOf;                                // 'fuel' on the rebate variant
}
// Tunables: potPerWeek 4, potMax 12, donorCut 1/3, dealSeverity 2, dealHeat 10
```
Funder ids: `wealthy`, `fuel`, `fuel_rebate`, `everyone`, with spec 4.3's numbers. Starting tags: wealthy `{tax: 1, business: -1}`, fuel `{tax: 1, emissions: 1, cost_of_living: -1}`, fuel_rebate `{tax: 1, emissions: 1}`, everyone `{tax: 2, cost_of_living: -1}`. Match the sign convention existing tax clauses use, such as `carbon_levy` and `sales_tax_rise`.

- [ ] **Step 1: Write failing tests:**
  - `'funders match the design'` (shipped): the four ids; `raises` 4, 6, 4, 6; moods wealthy `{wealthy: -20}`, fuel `{poor: -15, middling: -8}`, fuel_rebate `{poor: -5, middling: -8}`, everyone −8 for all three.
  - `'places know their wealth'` (shipped): wealthy `sutton, moor_villages, capital_belt`; poor `riverside, hillcrest, hollow_moor, carrow`; the rest middling.
  - `'ambition costs money'` (shipped): for every player template, let `greenest` be its legal set (maxClauses, at most one site) with the highest green sum (−emissions + airWater + nature). Per tier, the mean cost of `greenest` is 10–13, and the mean cost over all legal sets is 4–7. No non-rider clause costs more than 5.
  - `'taxes bring money in'` (shipped): `carbon_levy`, `household_carbon_price`, `energy_windfall_tax`, `sales_tax_rise`, `frequent_flyer_levy`, `meat_and_dairy_levy`, `kingsford_congestion_charge`, `lorry_mile_charge`, `second_homes_levy`, `workplace_parking_levy`, `empty_homes_tax`, `clean_air_zone` cost −3 to −1; `council_tax_freeze`, `fuel_duty_freeze`, `levy_repeal`, `corporation_tax_cut`, `air_passenger_tax_cut` cost at least 2.
  - Validator: rejects duplicate funder ids, `raises < 1`, unknown tags, positive `opinion`, a `rebateOf` naming no funder, a non-rider clause costing over 5 or under −3, a rider costing under 0, and a pack with funders but no places.
- [ ] **Step 2: Run** `fvm flutter test test/sim/content_test.dart test/content/real_content_test.dart` — fails to compile.
- [ ] **Step 3: Implement.** Price non-rider clauses in two passes. First by formula: `max(current cost, ceil(max(0, green) / 3))`, capped at 5. Then by hand: the tax and tax-cut lists above, and whatever the mean-cost test needs, keeping costs believable (a ban needs enforcing and compensating; a study is cheap). Rider costs, effects and tags do not change. If a listed clause makes a range impossible, change the range's clauses, not the test, and say so in the report.
- [ ] **Step 4: Run** `fvm flutter test --exclude-tags slow` — pass.
- [ ] **Step 5: Commit** `content: what clauses cost and who can pay`

### Task 2: The pot and the choice

**Files:** Create `lib/sim/rules/budget.dart`, `test/sim/budget_test.dart`. Modify `career.dart`, `action.dart`, `engine.dart`, `lean.dart`, `draft.dart`, `run_generator.dart`, `promotion.dart`, `bots.dart`.

**Interfaces — consumes** Task 1's. **Produces:**
```dart
// CareerState gains: int? pot            (null = feature off)
// Bill gains:        String? funderId    (a FunderDef id, or 'deal:<donorId>'; null = nobody)
const factory PlayerAction.chooseFunder(String? funderId) = ChooseFunder;
const factory PlayerAction.dropClause(String clauseId) = DropClause;
// budget.dart
const dealPrefix = 'deal:';
String? dealDonorId(String? funderId);
int billCost(ContentPack c, Bill bill);                    // non-rider clauses; may be negative
int raisedBy(CareerState s, ContentPack c, Bill bill);     // a deal raises exactly the shortfall
int shortBy(CareerState s, ContentPack c, Bill bill);      // after the funder; 0 when it fits, or the bill isn't the player's, or pot is null
bool canFund(CareerState s);                               // actions phase, own bill, pot on
List<String> funderChoices(CareerState s, ContentPack c);  // tax ids, then available deals
int funderLean(CareerState s, ContentPack c, Bill bill, SimCharacter ch); // 0 for a deal
double funderVotes(CareerState s, ContentPack c, String funderId);        // election points; negative costs votes
```

- [ ] **Step 1: Write failing tests** in `budget_test.dart`, on the shipped pack:
  - `'the pot fills each week'`: 4 after `startWeek` in week 1; 8 in week 2 if nothing was spent; never over 12; 0 after a promotion, then 4.
  - `'only your own bills cost public money'`: `shortBy` is 0 for rival and crisis bills whatever they cost.
  - `'a short bill cannot go to the vote'`: cost 9, pot 4: `ToVote` is not legal and `reduce` throws `IllegalAction`; legal with `fuel` at cost 10, not with `wealthy`; legal with any deal.
  - `'choosing who pays is free and changeable'`: `actionsLeft` unchanged; null clears it; illegal on a rival's bill, outside the actions phase, or with `pot == null`. `legalActions` lists every choice but the current one.
  - `'deals come from dirty donors'`: only dirty donors with a `demandTag` serving in this career at this tier, met or not, already tapped for a donation or not; not one that has funded a bill this term.
  - `'dropping a clause is free'`: at tier 1; `actionsLeft` unchanged; not below one clause; own bill only; a price it alone met stops being met (the rule `draft` uses, shared).
  - `'a bill can always be made to fit'`: for every shipped player template at pot 0, dropping to the cheapest clause plus `everyone` fits.
  - `'the choice outlives an edit'`: choose `wealthy`, add a clause in a meeting: `funderId` unchanged and `ToVote` is illegal again if short.
  - `'councillors react to a tax'`: a councillor with agenda `tax: -2` moves by `agendaTerm` of the funder's tags in `computeLean` and `estimatedStep`; a deal moves nobody.
  - `'funderVotes matches what passing would do'`: equals the change in `placesTerm` plus opinion × `electionOpinionFactor`; −0.9 for `wealthy` at tier 1 with fresh moods, closeTo 0.05; 0 for a deal.
  - `'an old save has no budget'`: `test/fixtures/m4_save.json` and a save with places but no pot load with `pot == null`, offer no funder, and play to the end.
  - `'every bot finishes'`: 50 careers each of `RandomBot`, `CleanBot`, `DirtyBot` and `OpportunistBot` end.
- [ ] **Step 2: Run** `fvm flutter test test/sim/budget_test.dart` — fails to compile.
- [ ] **Step 3: Implement.** A new career has `pot: 0` when the pack has funders, else null; `_startWeek` adds `potPerWeek`, capped at `potMax`; promotion sets 0 unless null. Bots get only a stop-gap here: when `ToVote` is illegal, take the cheapest tax that fits (by `funderVotes`), else drop the costliest clause. `RandomBot` ignores both new actions unless `ToVote` is illegal, then picks among them.
- [ ] **Step 4: Run** `fvm flutter test --exclude-tags slow` — pass.
- [ ] **Step 5: Commit** `feat(sim): bills cost public money, and you choose who pays`

### Task 3: What paying does

**Files:** Modify `budget.dart`, `engine.dart` (`_castVote`), `actions.dart` (`fundraise`), `journalist.dart`, `career.dart`, `content.dart` (log kinds, hints), `lib/ui/career/greybox.dart` (`LogLine`), `lib/dialogue/reply_facts.dart`, `lines.json` (shipped and fixture). Tests: `budget_test.dart`, `journalist_test.dart`, `reply_test.dart`.

**Interfaces — produces:**
```dart
// LogKind gains: taxed, corporateDeal  (also logKindNames and codexTriggerHints:
//   'Make somebody pay for a bill', 'Let a company pay for your bill')
// taxed data: {funderId, raised, opinionDelta}; corporateDeal data: {donorId, raised}, characterId = the donor's
CareerState payForBill(CareerState s, ContentPack c, Bill bill);   // after the player's bill passes
int donationAmount(CareerState s, ContentPack c, DonorDef d);      // used by fundraise and the hub
List<LogEntry> whoPaidForIt(CareerState s);                        // at most 3: largest raised first, then latest
```

- [ ] **Step 1: Write failing tests:**
  - `'a passed bill is charged'`: pot 4, cost 9, `fuel` → pot 1; a negative-cost bill adds to the pot, capped at 12; a failed bill changes neither pot nor anything else; a pass the player voted against is charged all the same.
  - `'the wealthy notice'`: Sutton's mood −20 and no other place's; jobs −1; opinion unchanged; every later `donationAmount` this term is ⅔, rounded down; not again by a second wealth tax; full after promotion.
  - `'fuel tax falls hardest on the poor'`: emissions −2, cost of living +2, Riverside and Hillcrest −15, Market Row −8, Sutton 0. With the rebate: cost of living unchanged, −5, −8, 0.
  - `'everyone pays'`: every place −8, opinion −2, cost of living +1.
  - `'a tax adds to what a site did'`: pollution of size 3 at Riverside plus `fuel` → mood −60; taxing alone never sets `burdened`, so no place organises.
  - `'a deal leaves a trail'`: one evidence of kind `corporateDeal`, severity 2, with the donor's character id; heat +10; an uncalled IOU from the player to that donor with their `demandTag`; money and `donorsTapped` unchanged; no mood or opinion change; that donor cannot fund again this term and can after a promotion if still serving.
  - `'a deal breaks as its own story'`: `scandalHeadline` uses `scandal_headline_deal` lines, fills every slot and names the donor, including after the donor retires.
  - `'nobody mentions a deal'`: `buildReplyFacts` on a bill funded by a deal contains neither the donor's name nor any word for it; on a taxed bill it may name the tax.
  - `'who paid for it'`: at most 3, deals and taxes both, all tiers; empty when pot is null.
- [ ] **Step 2: Run** — fails.
- [ ] **Step 3: Implement.** In `_castVote`, call `payForBill` after `applySite` and before `journalistRoll`. The donor cut is derived from this tier's `taxed` log entries, not stored. Add three `scandal_headline_deal` lines using `{name}` and `{donor}`.
- [ ] **Step 4: Run** `fvm flutter test --exclude-tags slow` — pass.
- [ ] **Step 5: Commit** `feat(sim): taxes anger, deals leave a trail`

### Task 4: Bots and balance

**Files:** Modify `bots.dart`, `sweep.dart`, `tool/sim_sweep.dart`, `tunables.json`, `funders.json`, `clauses.json` (costs only), `world.json`. Tests: `bots_test.dart`, `shipped_ranges_test.dart`.

**Interfaces — produces:** `SweepReport.funders: Map<String, int>` (tax id, or `deal`, or `nobody` → the player's passed bills), shown by the sweep tool.

- [ ] **Step 1: Write failing tests:**
  - `'bots pay for what they pass'`: the clean bot never takes a deal; the dirty bot takes one whenever short and one is on offer; the opportunist takes one only when short and its heat band is cool, else pays as the clean bot does.
  - `'bots only draft what they can fund'`: over 100 careers no bot drops a clause from a bill it drafted that week.
  - `'careful cheating pays'` (existing, slow) becomes: pooled `careful.won >= 1.7 * honest.won`; every background's opportunist is disgraced in 5–20%. Replace its comment.
  - `'every payer has a use'` (slow): pooled over banded bots that don't cheat, each of the four taxes is 10–80% of funded bills; deals appear only for cheats.
- [ ] **Step 2: Run** — fails.
- [ ] **Step 3: Implement the policies.** An honest bot picks, among taxes that make its bill fit, the one with the best yes votes, then `funderVotes`, then score effect. Its drafting considers only bills it could fund, and it may draft a greener one that needs a tax when the votes hold.
- [ ] **Step 4: Balance.** Run `fvm dart run tool/sim_sweep.dart --careers 2000 --background all`. Move, in this order and as little as possible: `potPerWeek`, funder `raises`, clause costs, `dealHeat`/`dealSeverity`, then world targets. Never widen a band. Check the result on a second seed range (`--seed 50000`) that was not tuned to. **If 1.7 can't be reached inside the other bands after a serious attempt, stop: report BLOCKED with a table of what was tried.**
- [ ] **Step 5: Run** `fvm flutter test` — all pass, slow tests included.
- [ ] **Step 6: Commit** `feat(sim): bots choose who pays`, then `balance: the public budget`

### Task 5: Screens

**Files:** Create `lib/ui/career/funder_picker.dart`, `test/ui/budget_ui_test.dart`. Modify `bill_sheet.dart`, `hub_view.dart`, `draft_sheet.dart`, `vote_view.dart`, `recap_view.dart`, `ending_view.dart`, `site_picker.dart` (only to share row widgets).

**Interfaces — consumes** Tasks 2 and 3. **Produces:** `FunderPicker({state, content, onAction})`, read-only when `onAction` is null.

- [ ] **Step 1: Write failing tests:**
  - `'the picker says who pays and what it costs'`: cost 9, pot 4: "Costs 9", "Pot 4", "Short by 5"; a row each for Nobody, the three taxes and every available deal; the rebate is a toggle inside the fuel row; each row shows what it raises, whether that fits, its votes, and which places it angers by name. A deal's row says the player will owe them and "The Courier may look into it".
  - `'choosing updates in place'`: tapping a row in the open sheet dispatches `ChooseFunder`, and the sheet shows the new sum.
  - `'dropping a clause'`: the list offers each clause with its cost, never the last one, and dispatches `DropClause`.
  - `'the hub says why you cannot vote'`: short: "Short by 5" with a "Who pays?" button that opens the sheet at the picker, "Go to the vote" disabled, and the reason in text and for a screen reader. Not short: none of it.
  - `'the pot is on the week screen'`; `'the draft sheet shows the running cost'`.
  - `'the vote and recap'`: the vote view shows the choice read-only; the recap says who paid and what it did; nothing after a failed bill.
  - `'who paid for it'` on the ending, beside "Who lives with it".
  - `'nothing without a pot'`: none of the above, and clause cards show no public cost.
  - `'fits a small phone'`: 375×667 at text scale 1.5: no overflow, rows at least 44 high, semantics labels on every row, and the chosen row marked by more than colour.
- [ ] **Step 2: Run** `fvm flutter test test/ui/budget_ui_test.dart` — fails.
- [ ] **Step 3: Implement**, in the existing greybox style. Clause cards read "Costs 3" or "Brings in 2"; riders keep `$2k`.
- [ ] **Step 4: Run** `fvm flutter test --exclude-tags slow` — pass.
- [ ] **Step 5: Commit** `feat(ui): who pays?`

### Task 6: Codex, playthrough, write-up

**Files:** Modify `codex.json`, `docs/superpowers/content-review-m4.md`, `integration_test/career_device_test.dart`. Create `docs/superpowers/plans/2026-12-10-public-budget-outcome.md`.

- [ ] **Step 1: Codex.** Two entries triggered by `taxed` and `corporateDeal`, in the existing shape with `reviewed: false`: the gilets jaunes (2018 French fuel tax), and one court-proven case of a company paying for public works for favours. Each claim checked against a fetched source, and both added to the review list.
- [ ] **Step 2: Playthrough.** Extend the scripted career: on a short bill, open the picker from the hub, pick a tax by tapping its row, see it in the recap, and see "Who paid for it" in the ending. No check may be skippable. Run `fvm flutter test integration_test/career_device_test.dart -d macos`.
- [ ] **Step 3: Run** `fvm flutter test`, then `fvm flutter build macos --release`.
- [ ] **Step 4: Write the outcome** against spec section 7, with the balance table and owner to-dos (the two Codex entries, the re-priced clauses, a playtest). Claim no human playtest.
- [ ] **Step 5: Commit** `docs: public budget outcome`
