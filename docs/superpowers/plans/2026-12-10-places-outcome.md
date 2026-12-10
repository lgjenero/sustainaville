# Places outcome: where does it go?

Spec: `docs/superpowers/specs/2026-12-10-places-design.md`. Branch `feat/places`, cut from `main` at 99b087b (f3fda9f is its first commit).

The work was done as 8 tasks (sim model, siting rules, effects, longer terms, content, bots and balance, screens, and this playthrough). Tasks 1 to 7 were each reviewed. Nobody has played this on a device by hand: every claim below comes from the automated tests, the bot sweeps and one scripted macOS run.

## Results against spec section 7

| Line | Result |
|---|---|
| Balance bands of the M4 outcome hold for all four backgrounds, tier-1 bands for the activist | Met on seeds 1000-2999 and on a second range, 50000-51999, that was not tuned to. Table below. Margins are thin in two places. |
| 30-45% of bills in each tier have a sited clause | Met. Over four blocks of 300 careers: tier 1 35.1-37.9%, tier 2 39.7-40.8%, tier 3 31.8-35.2%. A test holds the band. |
| Dumping bot wins more tier-1 elections and ends with a lower world score than the least-harm bot | Met, but small. 59.0% against 56.5% of tier-1 elections won, and world score 25.99 against 26.28 (difference -0.30, standard error 0.05). Compared career by career on the same 2,000 seeds the result is clear (70 careers only the dumper won, 20 only the sparer). Compared as two unrelated samples a 2.5 point gap would not be conclusive. A second range gives 58.6 against 55.5. |
| A place organises in 10-30% of the dumping bot's careers | Met: 18.9-24.1% across the four backgrounds on both ranges. |
| An M4 save loads and finishes | Met by a test on a save fixture (tier 1, week 3, no places, 4-slot schedule). |
| A macOS playthrough picks a site and sees it in the recap and ending | Met, once: see below. |

### The macOS playthrough
`integration_test/career_device_test.dart`, run with `-d macos`. It passed. The scripted journalist career, seed 71, plays all three tiers through the real app:
- From week 4 of tier 1, at "Go to the vote", the test opens "Read the bill", checks the picker title, and taps a place's row (`site-hillcrest`, not the chief's suggestion). It then checks that the bill's `sitePlaceId` is that place, closes the sheet and checks that the hub's bill card names the place.
- On each recap after a sited bill passed it checks "Where it went" and the "Mood at ..." line; on other recaps it checks the section is absent. On the recap of the bill whose site it picked it checks that the screen names that place, and at the end that this happened at least once. 7 recaps showed it, rival and crisis bills included.
- At the ending it checks "Who lives with it" and every line under it: Hollow Moor and Ashby Bridge: the gas plant; Hillcrest estate: the food-waste digester; The uplands: the pylon line.
- Nothing is seeded by hand. The seed search plays careers through the reducer with the same moves (choose a site once from tier-1 week 4, vote yes, one debate answer) and takes the first seed where the career completes and a burden passes at a place the script chose. The test's existing set-up is unchanged: in-memory saves, the profile injected to unlock the journalist, and `newCareer(seed:)` to pin the seed after the picker.
- The sited bill passed with the script's choice, so no bill had to be forced.

## Balance (2,000 careers per bot, seeds 1000-2999, after Task 6)

| Background | Clean won (2-8%) | Dirty completed (30-50%) | Dirty disgraced (>=25%) | Random completed (<2%) | Dirty, place organised (10-30%) |
|---|---|---|---|---|---|
| Activist | 5.7 | 35.4 | 34.0 | 0.7 | 21.3 |
| Lawyer | 4.8 | 39.7 | 28.1 | 0.4 | 24.1 |
| Business heir | 5.9 | 32.9 | 31.3 | 0.3 | 19.6 |
| Journalist | 5.6 | 44.5 | 29.3 | 1.3 | 22.1 |

Second range, seeds 50000-51999: clean won 5.5 / 4.3 / 5.5 / 5.7; dirty completed 35.4 / 40.0 / 31.9 / 42.7; random completed 0.3 / 0.8 / 0.5 / 1.9.

Activist, tier 1: clean promoted 49.3% (band 30-60), score clean 22.29 against dirty 25.99, dirty disgraced 18.6% (at least 10), random promoted 12.3% (under 25).

Thin margins to know about:
- Random journalist completed 1.3% and 1.9% on the two ranges, against a limit of 2.
- Business heir dirty completed 32.9% and 31.9%, against a floor of 30.
- Tier-3 airWater target is 99, so that lever is used up; more difficulty would have to come from `careerWinScore`.
- A dirty bot now reaches the win score in 1.4-1.9% of careers (it was 3.9-5.2%), so the Fixer ending is rarer. It is one of two ways to unlock the business heir.

## Owner finding: honest play beats dirty play
Against the redesign's intent, the clean bot wins more often than the dirty bot, and this predates the branch. On 1,000 careers each: before this branch (M4, 99b087b) clean won 4.1% against 0.9% for dirty; now it is 4.6% against 1.8%. Dirty play was meant to be the winning tool and clean play the long shot. This branch did not touch it because it is outside this design. Suggestion: take it up in the public budget work, where taxes, subsidies and who pays give dirty play more to buy.

Related: of 1,000 clean careers now, 48.9% reach tier 2, 48.2% reach tier 3 and 48.2% complete. Tiers 2 and 3 almost never stop an honest player.

## What the places do to the game
The dump-versus-spare effect is small: 59.0% against 56.5% of tier-1 elections. Pollution reaches the player's own tier-1 bills through only two templates (`zero_waste`, `dump_fire_response`), and only 18-21% of careers differ between the two bots at all. The effect is real but it is not the strong temptation the spec describes. Raising it means more tier-1 pollution templates, or a larger place-vote term, which would also move every band above.

## What changed from the plan, and why
- **Organise chance 15% to 12%.** With the other changes and 15%, the dirty lawyer completed 28.2% (floor 30). Spec 4.5 now says 12% (tuned from 15%).
- **Balance numbers moved (Task 6).** Tier-3 target emissions 18 to 8, airWater 92 to 99, nature 88 to 97 (the tier is 7 weeks, not 6, so clean wins were too common); `heatDecayPerWeek` 7 to 8; `startOpinion` 37 to 36. Votes, lean and harm tunables were not touched.
- **Clause, event and bill texts lost their fixed locations (Task 5 fix round).** Clauses that fit every place, events and bill titles that named a site were reworded so no text contradicts the player's choice. Two Codex entries were added.
- **Shared maths (Ruling A).** The votes shown in the picker and the election's places term use one helper, so they cannot drift.
- **Random bot ignores sites (Ruling F).** A free, endless action would skew its baseline.
- **No mid-term replacement of a place's councillor (Ruling D).** The chamber is fixed within a tier, so the spec's "a councillor who replaces another takes over their place" has no code.
- **Burdened is set whether the player is blamed or not (Ruling H).** Organising still needs mood of -30 or worse, which only the player's own blame causes.
- **Picker is an uncapped estimate (Ruling K).** The recap logs the real air change after the 0-100 clamp. The picker cannot know it, because the bill's own effects land first.
- **Picker shows two risks in words (Rulings L, N).** "The Courier may look into it" and "People there may organise", so every cost is visible before committing. On a rival bill they read "if you vote yes".
- **Ontario codex entry keeps three sources on one study (Ruling I).** They are not independent of each other.
- **A saved M4 career keeps playing as it was:** empty places mean the feature is off, including at promotion.

## Deferred
- The quarter rule (no clause over a quarter of a tier's sited bills) is tight at tier 2: `ash_lagoon_cleanup` is 24.2%, and 26.9% on seeds 300-599.
- Tier-3 crisis sites are rare.
- Picker rows are tall: four rows need scrolling on a small screen.
- A benefit at an already-angry place can show "may organise" (true, but odd).
- A stale bill sheet could dispatch an illegal `ChooseSite` (unreachable); stale `sitePlaceId` reuse (Ruling G) is untested.
- The playthrough re-creates the career with `newCareer(seed)` after the picker, so the picker career's background is asserted and then discarded.

## Owner to-do
- **Review the two Codex entries** (`warren_county`, `ontario_turbines`; both `reviewed: false`) and the rewritten clause texts, which lost their fixed locations.
- **Playtest for length.** Terms are now 5 / 6 / 7 weeks, 18 weeks in all. The 60-80 minute target in spec 4.6 has not been measured.
- **Playtest the site choice.** Whether the picker reads clearly and whether the temptation is felt, given the small effect above.
- **Decide on the finding** that honest play wins more than dirty play, probably in the public budget work.
- **Still open from the M4 outcome:** review the 30 Codex entries and set `reviewed: true`; review the gallery, ending and background copy; playtest the journalist, the tier-3 populist penalty and the player-versus-rival green clauses; run the gates on an iPhone with 8 GB of RAM; check the Gemma licence; delete the root `env` file and rotate the key it held.

## After the merge
Two owner-approved changes: the most burdened place in each tier is now strictly the cheapest to dump on, and a place no longer needs a heavy burden to organise. All bands still hold without retuning. Dumping against sparing at tier 1: 60.4% v 57.0% of elections won. A place organises in 22.6-27.8% of the dumping bot's careers. The tables above are from before this.
