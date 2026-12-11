# Public budget outcome: who pays?

Spec: `docs/superpowers/specs/2026-12-10-public-budget-design.md`. Branch `feat/public-budget`, off 8edc03b.

Six tasks: content and prices, the sim rules, what payers do, bots and balance, the screens, and this one. Tasks 1 to 5 were each reviewed; a review of this one is scheduled. Nobody has played it by hand: every claim below comes from tests, bot sweeps and one scripted macOS run.

## Results against spec section 7

| Line | Result |
|---|---|
| Per background: honest wins 2-8%, reckless cheat finishes 30-50% and is disgraced in at least 25%, random finishes under 2%; the tier-1 bands hold | Met on seeds 1000-2999 and, for the full-career bands, on 700000-701999, which were not tuned on. The tier-1 bands are checked on seeds 1000 only. |
| Careful cheat wins at least 1.7 times as often as the honest player, over all backgrounds | Met: 2.27 times on seeds 1000 (8.19% v 3.61%), 1.81 on 700000 (8.24% v 4.56%). |
| Careful cheat disgraced in 5-20% | Met: 5.8-7.2% and 5.6-7.5%, close to the floor. |
| Each of the four funders at least 10% of funded bills for some bot that chooses on votes or score | Met. The honest bot pays with fuel and a rebate 47%, everyone 23%, the wealthy 15%, fuel without a rebate 15%. The careful cheat uses a deal for 65%. |
| No bot picks one funder over 80%, except cheats and the deal | Met: the highest of the bots that never cheat is the honest bot's fuel tax, 62% with and without the rebate together. |
| An M4 save and a places save load and finish | Met by a test. The places save is a generated career with its pot removed, not a file from that version. |
| A macOS playthrough taxes someone, sees it in the recap and in the ending | Met, once: see below. |

### The macOS playthrough
`integration_test/career_device_test.dart`, run with `-d macos`. It passed. The scripted journalist career, seed 87, plays all three tiers through the real app:
- On every bill that is short, it checks that "Go to the vote" is off, taps "Who pays?" on the hub, and taps the row that taxes the wealthy. If the bill is still short it drops its dearest clause from the list in the picker. It then checks that the vote is on. This happened on 7 bills, one of which needed a clause dropped as well.
- All 7 passed. On each one's recap it checks that "Who paid" names the bill and the tax. On the other recaps it checks that the section is absent, or says that the pot paid.
- At the ending it checks "Who paid for it" and its three lines: the Clean Rivers Act, the Fair Pay and Prices Act and the Industrial Strategy Act, each with "you chose to tax the wealthy". It also checks that the career unlocked the yellow vests Codex entry.
- Nothing is set up by hand: the test tries seeds in order and takes the first whose career finishes, raises a tax and builds a burden at a place it chose. No check can be skipped: the recaps must match the taxes in the career's log one for one, and there must be some.
- It taxes but never makes a deal. Deals on screen are covered by widget tests only.

## Balance (2,000 careers per bot and background, commit 34910d5; no number has moved since)

Percentages. "Honest" is the clean bot, "reckless" the dirty bot, "careful" the opportunist.

| Seeds 1000-2999 | Honest won (2-8) | Reckless finished (30-50) | Reckless disgraced (>=25) | Careful won | Careful disgraced (5-20) | Random finished (<2) |
|---|---|---|---|---|---|---|
| Activist | 3.4 | 32.6 | 32.1 | 7.8 | 7.2 | 0.8 |
| Lawyer | 3.8 | 39.6 | 28.0 | 7.8 | 5.9 | 0.8 |
| Business heir | 3.3 | 31.4 | 31.1 | 7.5 | 5.8 | 0.3 |
| Journalist | 4.0 | 41.1 | 29.8 | 9.7 | 6.7 | 1.4 |
| **All** | **3.61** | | | **8.19** | | |

| Seeds 700000-701999, run once | Honest won | Reckless finished | Reckless disgraced | Careful won | Careful disgraced | Random finished |
|---|---|---|---|---|---|---|
| Activist | 4.8 | 32.1 | 32.0 | 8.3 | 7.5 | 0.5 |
| Lawyer | 3.9 | 40.0 | 26.8 | 8.1 | 6.0 | 1.1 |
| Business heir | 4.8 | 32.1 | 29.5 | 7.8 | 5.6 | 0.4 |
| Journalist | 4.9 | 43.4 | 29.0 | 8.8 | 6.3 | 1.9 |
| **All** | **4.56** | | | **8.24** | | |

### Checks on fresh seeds that failed on the way
- **Seeds 300000, an earlier balance (a5ba665).** It passed every test on seeds 1000 (ratio 1.93), then failed: ratio 1.59, and the reckless activist finished 29.5%. It was retuned.
- **Seeds 500000, a later balance (8fe64ae).** Ratio 2.06, but the random journalist finished 2.3% against a cap of 2. It was retuned again.

So passing on seeds 1000 alone proves little. The same numbers give 2.27 on one range and 1.81 on another.

### Thin margins
- Ratio 1.81 against 1.7 on the fresh range.
- Random journalist finished 1.9% on it, against a cap of 2.
- Reckless business heir finished 31.4%, against a floor of 30; the activist 32.1%.
- Reckless lawyer disgraced 26.8%, against a floor of 25.
- Careful business heir disgraced 5.6%, against a floor of 5.

### What a deal risks
Almost nothing. The same bots with and without deals, 2,000 careers for each background, all four together:

| Seeds 1000-2999 | Won | Finished | Voted out | Disgraced | A deal's story broke |
|---|---|---|---|---|---|
| Honest | 3.6 | 53.3 | 46.8 | 0 | |
| Honest, but takes deals when short | 7.7 | 51.3 | 48.6 | 0.03 | 42 |
| Careful cheat, no deals | 4.1 | 62.5 | 30.2 | 7.3 | |
| Careful cheat | 8.2 | 62.1 | 31.5 | 6.4 | 48 |

Seeds 700000-701999 agree: 4.6 to 8.1 won for the honest bot, 5.0 to 8.2 for the cheat. Deals about double wins and cost at most 2 points of finishing; the cheat's disgraces come from its other dirt. So nearly all of the careful cheat's lead is the deals, which are nearly free. The spec (section 2) says their price is "scandal and debt". See "Owner to-do".

## What differs from the design

| | Design | Now |
|---|---|---|
| Raises: wealthy / fuel / fuel with rebate / everyone | 4 / 6 / 4 / 6 | 4 / 4 / 3 / 5 |
| Fuel tax, with or without a rebate: emissions | -2 | -1 |
| Deal: severity of its evidence | 2 | 1 |
| Deal: heat | +10 | +1 |
| Deal: least weekly chance its story runs | none | 5% |
| A deal and the ending | evidence counts against a clean win | any deal rules out a clean win, even if buried |
| Pot: most it holds | 12 | 10 (still 4 a week) |

Outside the design's own numbers, these also moved:

| | Before | Now |
|---|---|---|
| Starting campaign money | $5k | $3k |
| Starting public opinion | 36 | 42 |
| Tier-3 start: emissions / air and water / nature | 82 / 34 / 30 | 92 / 24 / 20 |
| Tier-3 target: the same | 8 / 99 / 97 | 0 / 100 / 100 |

- **A term costs what its worst scandal costs.** A second story hurts opinion only as far as it is graver than the first, and scandals cost election points once a term. All of them still count towards disgrace. This applies to old saves too.
- **Councillors never mention a tax.** Section 5 says they may. It does move their vote.
- **A careful cheat is not shielded by a cool head.** A deal's story can run however low the player's heat.
- **The wealthy notice pays at least $1k.** "A third less" never rounds a donor down to nothing.
- **Believable prices came first (Ruling C).** The plan's target for an average bill's cost was dropped, because it made odd prices. The greenest bills still average 10-13.
- **Saved careers keep their tier's targets.** The new tier-3 world applies from the next promotion.

## What to know
- **A bill can be short with no tax that covers it.** The greenest bills average 10-13. The pot gains 4 a week and holds at most 10, and a tax raises at most 5, so early in a term, or with the pot just spent, some need a deal or a dropped clause. That is the temptation working, but it may feel like a wall.
- **Taxing when nobody needs to pay.** The spec allows it. Fuel with a rebate is worth -1 emissions and tops up the pot, so a sharp honest player may do it as routine. The bots already do from tier 2, and the ratios above include it.
- **The tax is in the bill's impact,** both before the vote and in the recap's "Applied to the town". "Who paid" then marks the tax's share as "Included above".
- **Dropping a clause can't be undone at tier 1.** The list says so, but there is no confirm step.

## Deferred
- A clause added by typing or speaking in a meeting, or from "Did you mean…?", still doesn't show its price first. The "Add a clause" list does.
- The meeting screen itself overflows at 375x667 with text scale 1.5 in a widget test (its header, not this feature). The clause list fits.
- Small code debts: `budget.dart` and `lean.dart` import each other; `payForBill` and `funderLean` don't use `funderOf`; `funderVotes` doesn't clamp opinion; the drop row repeats `ChoiceRow`.
- Untested: the order of effects in a vote, `_priceEdit` capping, leaving a meeting newly short.

## Owner to-do
- **Review the two Codex entries**, `gilets_jaunes` and `lotte_k_sports`, both `reviewed: false`. They are in `docs/superpowers/content-review-m4.md`. The second is Lotte rather than Odebrecht, which bribed officials to win work instead of giving money to a cause. It names the company and the president but not the chairman, who was convicted and has been pardoned. It says what the courts accepted in his favour: the president asked, and it was hard to refuse. Check that it reads fairly. The money went to a nonprofit foundation, so "public works" is a loose fit.
- **Review the re-priced clauses:** 148 of 261 ordinary clauses changed cost, and 15 now bring money in.
- **Playtest.** Does choosing a payer feel like a choice, is the deal tempting, and is a short bill a puzzle or a nuisance? The terms' length is still unmeasured too.
- **Decide: should a deal cost more?** See "What a deal risks". Raising its price would mean re-checking the balance: the 1.7 target rests on deals.
- **Decide: should a payer be offered only when the bill is short?** See "Taxing when nobody needs to pay". Leaving it costs nothing now; closing it would mean re-checking the balance.
