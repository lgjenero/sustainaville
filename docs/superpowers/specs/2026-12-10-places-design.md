# Places: where does it go?

Status: draft for approval · 2026-12-10 · a milestone between M4 and M5. It comes before the M5 art because it changes the bill and map screens.

## 1. Intent
Some bills put something somewhere: an incinerator, a wind farm, a clinic. The player decides who lives next to it. A poor place suffers as much as a rich one, or more, but costs fewer votes. **That gap between harm and political cost is the temptation**, and it is how siting tends to work in reality.

Owner decisions:
- Model this on how it really works, by place size and wealth.
- Dumping on the weakest place **is a real winning move**. It usually works in the short term, sometimes comes back, and the ending always names who paid.
- The game may run longer to fit this in.

### Goals
- About a third of bills raise the question, and at least one per term is the player's own.
- The choice feeds the existing core: councillors' votes, the election, the world score, evidence.
- Every cost is visible before the player commits.

### Non-goals
- Full stats (jobs, emissions and so on) for every place.
- Compensation payments to a place, new meeting moves, and new classifier intents.
- The final map art (M5). Screens here are greybox.
- Moving a rival bill's site. The player can cut the clause or vote no.

### Anti-goals
- **Lecturing.** No text calls a choice wrong. Screens state what happened and who lives there.
- **A one-sided story.** Green projects meet local anger too.
- **Always backfiring.** If dumping never pays, this has failed.
- **Homework.** One question, four places, a few words each.

## 2. What reality says
| Finding | In the game |
|---|---|
| How likely residents were to organise best explained where US hazardous waste plants expanded ([Hamilton 1995](https://ippsr.msu.edu/research/testing-environmental-racism-prejudice-profits-political-power)) | Clout, separate from size |
| A 1984 consultant's report to California reportedly pointed to areas least likely to resist (second-hand, [National Academies](https://www.nap.edu/read/5803/chapter/9)) | The chief of staff suggests the place that costs least |
| Sites land where decline is already under way ([Mohai and Saha](https://news.umich.edu/targeting-minority-low-income-neighborhoods-for-hazar)) | Burden, which builds up |
| Ontario's government lost 4–10% of the vote where turbines were built ([Stokes](https://blogs.lse.ac.uk/usappblog/2015/11/18/governments-who-push-popular-climate-policies-can-be-punished-at-the-ballot-box-by-local-and-vocal-minorities)) | Eyesores cost votes without harming health |

## 3. Approaches considered
- **A. Places with a few traits, used by some bills (chosen).** Readable on a phone, reuses existing systems.
- **B. Every place has its own full stats and opinion.** Richer, but too heavy: every clause would need effects for each place.
- **C. Flavour only:** places appear in text and on the map with no rules. Cheap, but there is no decision in it.

## 4. Rules
All numbers are starting tunables.

### 4.1 Places
Four per tier. Fixed traits: **voters** (share of the electorate, totalling 100) and **clout** 1–3 (money, organisation, contacts). Changing: **burden** 0–5 (what is already dumped there), **mood** −100..100 toward the player (starts at 0), and **organised** (yes or no).

| Tier | Place | Voters | Clout | Starting burden |
|---|---|---|---|---|
| 1 | Riverside flats: rented, by the plant | 20 | 1 | 3 |
| 1 | Hillcrest estate: big, poor, at the end of the bus line | 40 | 1 | 1 |
| 1 | Market Row: shops, well connected | 25 | 3 | 1 |
| 1 | Sutton and the Upper Wend: small, wealthy | 15 | 3 | 0 |
| 2 | Hollow Moor and Ashby Bridge: coal towns | 15 | 1 | 4 |
| 2 | Saltmouth: the port | 25 | 1 | 2 |
| 2 | Kingsford: the city | 45 | 3 | 1 |
| 2 | The moor villages: scattered, some wealthy | 15 | 2 | 0 |
| 3 | Carrow: the steel coast | 15 | 1 | 4 |
| 3 | The uplands: farms and hill towns | 20 | 1 | 1 |
| 3 | The northern cities | 35 | 2 | 2 |
| 3 | The capital and its commuter belt | 30 | 3 | 1 |

The most burdened place in each tier is strictly the cheapest to dump on (tuned after the first build, where ties blunted the temptation).

### 4.2 Councillors
Each of the four other chamber members represents one place. Archetypes may list places that suit their bio; the generator matches those first and deals the rest by seed. The rival holds one like anyone else, and takes a new one when promoted. The player has none: the whole electorate votes for them. A councillor who replaces another takes over their place.

### 4.3 Sited clauses
A clause may have a **site kind** and a **size** (1–3):
- **Pollution** (incinerator, gas plant): harms health and is resented.
- **Eyesore** (wind farm, pylons, new homes): resented, no health harm.
- **Benefit** (clinic, trees, park): welcomed.

A bill has at most one sited clause; generation, drafting and amending respect this. Existing clauses are converted, about 5 burdens and 3 benefits per tier, and their texts lose fixed locations. Candidates: incinerator, landfill, council homes, cooling centres (tier 1); gas peaker, wind farm, new town, ambulance stations (tier 2); nuclear, reservoir, pylons, asthma clinics (tier 3). Every place in the tier is allowed.

### 4.4 Choosing
- **Player and crisis bills:** the player picks any time before calling the vote, free and changeable. It starts on the chief's suggestion: for burdens the place costing fewest votes, for benefits the one gaining most.
- **Rival bills:** sited at the weakest of the three places that are not the rival's own. Fixed.
- **Weakest** means costing the fewest votes in the election; ties go to the lowest clout, then the highest burden. The chief's suggestion and the dumping bot use the same rule.

### 4.5 Effects
**While the bill is on the floor**, the place's councillor's lean moves by size × 5 / 8 / 10 for clout 1 / 2 / 3: down for burdens, up for benefits. This counts in estimates, because it is public. A price still buys them: selling out their own ward is allowed.

**When it passes:**
- **Mood:** size × 15, down or up, if the player is to blame (or thanked): their own bill, a crisis bill, or a rival bill they voted for. A rival bill they voted against still adds burden and harms the world, but costs them no mood.
- **Burden:** pollution adds its size (maximum 5).
- **World:** pollution also costs air and water: size × the burden before it × 0.5. The worst place to dump is the one already dumped on, so **the easy choice costs the score**.
- **The Courier:** a pollution or eyesore clause the player is to blame for at a clout 3 or organised place costs 3 public opinion.
- **Evidence:** pollution the player is to blame for, in a clout 1 place that already had burden 2 or more, leaves severity 1 evidence of a new kind. The journalist finds it the same way as any other. A second one can cost a clean win.

**Organising:** each week-end, a place given pollution or an eyesore this term, with mood of −30 or worse, has a 12% chance to organise (tuned from 15%). It then counts as clout 3 for the rest of the term, and public opinion falls by 3.

**Election:** a new term, **places** = sum of voters% × mood × turnout × 0.3, with turnout 0.4 / 0.7 / 1.0 for clout 1 / 2 / 3. Example: size 3 pollution gives −45 mood. At Riverside that is −1.1 points, and at Market Row −3.4. Organised, Riverside's becomes −2.7.

**Promotion:** new places, fresh moods. Mood changes in no other way. Evidence and the record of who was dumped on carry up.

### 4.6 Longer terms
Terms go from 4 / 5 / 6 weeks to **5 / 6 / 7**, about 60–80 minutes a career. Week 4 is always a player bill, generated with a sited clause already in it (the player may still cut it); week 1 of the career never has one. The world targets and tunables are rebalanced for the extra weeks.

## 5. What the player sees
```
 WHERE DOES THE INCINERATOR GO?
 ( ) Riverside flats    20% of voters   Few will fight it
     Already: the plant, the dump       Votes -1.1   Air -4.5
 ( ) Hillcrest estate   40% of voters   Few will fight it    Votes -2.2   Air -1.5
 ( ) Market Row         25% of voters   Will fight hard      Votes -5.2   Air -1.5
 (o) Sutton             15% of voters   Will fight hard      Votes -3.8   Air  0
```
Votes is the whole election cost: the places term plus the Courier's 3 opinion (1.8 points). The bill's vote count beside it updates with the choice.
- **Bill:** this picker, with the councillor for each place. Votes not yet learned show "?", as today, so the player still has to talk to people.
- **Week screen and meetings:** each councillor's place.
- **Recap:** where it went and what it cost. **Election:** the places term.
- **Ending:** "Who lives with it", up to three plain lines, such as "Riverside flats: the incinerator."
- **Codex:** two or three sourced entries, unlocked by siting or by a place organising. Owner reviews them.

## 6. Constraints
- Pure-Dart sim, deterministic by seed; content in JSON with the validator extended.
- A career saved before this keeps playing as it was: no places, no site effects from converted clauses, and term length read from its saved schedule rather than the new tunables.

## 7. Done when
- The balance bands in the M4 outcome hold for all four backgrounds, with the tier-1 bands for the activist.
- 30–45% of bills in each tier have a sited clause.
- Two otherwise identical bots, 2,000 careers each, compared on averages: the one that dumps on the weakest place wins **more** tier-1 elections and ends with a **lower** average world score than the one choosing the least harmful place.
- A place organises in 10–30% of the dumping bot's careers.
- An M4 save loads and finishes. A macOS playthrough picks a site and sees it in the recap and ending.

## 8. Left to the builder
Code structure, exact copy, bot tie-breaks, which clauses convert, and any tunable here that the bands require moving.

## 9. Next, if approved
A public budget (taxes, subsidies and who pays) is a separate design built on top of this. Nothing here depends on it.
