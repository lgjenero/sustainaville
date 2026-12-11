# Public budget outcome: who pays?

Spec: `docs/superpowers/specs/2026-12-10-public-budget-design.md`. Branch `feat/public-budget`, off 8edc03b.

Six tasks: content and prices, the sim rules, what payers do, bots and balance, the screens, and this one. Tasks 1 to 5 were each reviewed; a review of this one is scheduled. Nobody has played it by hand: every claim below comes from tests, bot sweeps and one scripted macOS run.

## Results against spec section 7

| Line | Result |
|---|---|
| Per background: honest wins 2-8%, reckless cheat finishes 30-50% and is disgraced in at least 25%, random finishes under 2%; the tier-1 bands hold | Met on seeds 1000-2999 and, for the full-career bands, on 900000-901999, which were not tuned on. The tier-1 bands are checked on seeds 1000 only. |
| Careful cheat wins at least 1.7 times as often as the honest player, over all backgrounds | Met: 2.15 times on seeds 1000 (7.8% v 3.6%), 2.02 on 900000 (8.6% v 4.3%). |
| Careful cheat disgraced in 5-20% | Met: 6.3-9.7% and 6.7-10.5%. |
| Each of the four funders at least 10% of funded bills for some bot that chooses on votes or score | Met. The honest bot pays with fuel and a rebate 47%, everyone 23%, the wealthy 15%, fuel without a rebate 15%. The careful cheat now uses a deal for 38% of all its passed bills. |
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

## Balance (2,000 careers per bot and background, branch `feat/riskier-deals`, commit 28d078f)

Percentages. "Honest" is the clean bot, "reckless" the dirty bot, "careful" the opportunist.

| Seeds 1000-2999 | Honest won (2-8) | Reckless finished (30-50) | Reckless disgraced (>=25) | Careful won | Careful disgraced (5-20) | Random finished (<2) |
|---|---|---|---|---|---|---|
| Activist | 3.4 | 33.5 | 44.0 | 7.4 | 9.7 | 1.6 |
| Lawyer | 3.8 | 39.9 | 38.4 | 8.1 | 6.3 | 0.8 |
| Business heir | 3.3 | 35.2 | 39.1 | 6.6 | 6.3 | 0.5 |
| Journalist | 4.0 | 42.6 | 37.7 | 9.0 | 6.9 | 1.7 |
| **All** | **3.6** | 37.8 | 39.8 | **7.8** | 7.3 | 1.1 |

| Seeds 900000-901999, run once | Honest won | Reckless finished | Reckless disgraced | Careful won | Careful disgraced | Random finished |
|---|---|---|---|---|---|---|
| Activist | 4.6 | 31.6 | 45.1 | 8.6 | 10.5 | 1.3 |
| Lawyer | 3.4 | 37.7 | 39.9 | 8.4 | 6.7 | 1.0 |
| Business heir | 4.5 | 34.6 | 40.1 | 7.8 | 7.4 | 0.4 |
| Journalist | 4.7 | 41.2 | 37.6 | 9.9 | 7.0 | 1.8 |
| **All** | **4.3** | 36.3 | 40.7 | **8.6** | 7.9 | 1.1 |

### Checks on fresh seeds that failed on the way
- **Seeds 300000, an earlier balance (a5ba665).** It passed every test on seeds 1000 (ratio 1.93), then failed: ratio 1.59, and the reckless activist finished 29.5%. It was retuned.
- **Seeds 500000, a later balance (8fe64ae).** Ratio 2.06, but the random journalist finished 2.3% against a cap of 2. It was retuned again.

- **Seeds 800000, riskier deals (050a932).** Ratio 1.80, but the reckless activist finished 28.8% against a floor of 30. It was retuned once (28d078f).

So passing on seeds 1000 alone proves little. The same numbers gave a ratio of 2.13 on one range and 1.80 on another.

### Thin margins
- Random journalist finished 1.8% on the fresh range, against a cap of 2.
- Reckless activist finished 31.6% on it, against a floor of 30.
- Careful lawyer and business heir disgraced 6.3% on seeds 1000, against a floor of 5.

### What a deal risks
**When the Courier finds one hidden deal, it finds them all.** Each is a story of severity 2, and a career survives less than 3 in all at tier 1, 5 at tier 2 and 7 at tier 3. So two hidden deals end a career at tier 1, three at tier 2 and four at tier 3, or fewer with other stories already out. The term still pays for only one story in votes. The picker says it: "If it finds one of your 3 hidden deals, it finds them all".

Percentages over all four backgrounds, 2,000 careers each:

| Seeds 1000-2999 | Won | Finished | Voted out | Disgraced | A deal's story broke |
|---|---|---|---|---|---|
| Honest | 3.6 | 53.3 | 46.8 | 0 | |
| Honest, but takes every deal when short | 6.8 | 43.5 | 42.4 | 14.1 | 25.6 |
| Careful cheat, no deals | 4.4 | 65.3 | 31.3 | 3.4 | |
| Careful cheat, every deal when short and cool | 7.0 | 53.7 | 25.1 | 21.2 | 30.9 |
| Careful cheat, rationing deals (the shipped bot) | 7.8 | 61.4 | 31.3 | 7.3 | 30.6 |

Seeds 900000-901999, run once: honest 4.3 won, 52.0 finished; taking every deal 6.7, 43.8, 14.3 disgraced; the rationing cheat 8.6, 61.0, 7.9. The honest bot's disgraces come at tiers 1 / 2 / 3 in 1.0 / 4.1 / 9.0% of careers.

- **Rationing beats greed.** The rationing cheat wins more than the same cheat taking every deal, and is disgraced a third as often. It takes a deal only while its hidden deals and the stories out about it come to fewer than its tier, or in the last two weeks of the last term.
- **Living off deals still wins more than honesty,** 6.8 to 3.6, for a one in seven chance of disgrace.
- **Tier 1 is the mildest.** A deal's story now breaks there less often than it did (2.5% a week with no heat, from 5%), at the same price in votes. The danger is in holding two.

## What differs from the design

| | Design | Now |
|---|---|---|
| Raises: wealthy / fuel / fuel with rebate / everyone | 4 / 6 / 4 / 6 | 4 / 4 / 3 / 5 |
| Fuel tax, with or without a rebate: emissions | -2 | -1 |
| Deal: heat | +10 | +1 |
| Deal: least weekly chance its story runs | none | 2.5% |
| Deal: what its story brings out | itself | every hidden deal |
| A deal and the ending | evidence counts against a clean win | any deal rules out a clean win, even if buried |
| Pot: most it holds | 12 | 10 (still 4 a week) |

Outside the design's own numbers, these also moved:

| | Before | Now |
|---|---|---|
| Starting campaign money | $5k | $3k |
| Starting public opinion | 36 | 42 |
| Tier-3 start: emissions / air and water / nature | 82 / 34 / 30 | 92 / 24 / 20 |
| Tier-3 target: the same | 8 / 99 / 97 | 0 / 100 / 100 |
| Dirty donation: heat, severity | 10, 2 | 4, 1 |
| A story: public opinion lost per severity | 6 | 3 |
| A story: heat it takes off | 5 | 30 |
| A large bribe: heat | 20 | 23 |
| Courier: most weekly chance | 60% | 40% |
| Courier: weekly chance before heat and trust, at tiers 1 / 2 / 3 | 0 / 2 / 8% | 0 / 2 / 2% |

The last six came with riskier deals, so that the reckless cheat still finishes 30% of the time. All but the bribe make other dirt safer, in old saves too: the careful cheat without deals is now disgraced in 3.4% of careers, from 7.3%.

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
- **Check how risky deals now feel,** in a playtest: see "What a deal risks". No band was moved. Deals could be found more often, above all at tier 1, but the reckless cheat would probably finish less than 30% of the time: in sweeps before the last tuning, each extra 1% a week cost it 1 to 2 points.
- **Decide: is other dirt now too safe?** Six numbers moved to pay for riskier deals (see "What differs from the design"). One of them, the lighter dirty donation, lets a career with two of them count as clean, where one was the limit.
- **Decide: should a payer be offered only when the bill is short?** See "Taxing when nobody needs to pay". Leaving it costs nothing now; closing it would mean re-checking the balance.
