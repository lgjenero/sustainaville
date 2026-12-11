# Public budget outcome: who pays?

Spec: `docs/superpowers/specs/2026-12-10-public-budget-design.md`. Branch `feat/public-budget`, off 8edc03b.

Six tasks: content and prices, the sim rules, what payers do, bots and balance, the screens, and this one. Tasks 1 to 5 were each reviewed; a review of this one is scheduled. Nobody has played it by hand: every claim below comes from tests, bot sweeps and one scripted macOS run.

## Results against spec section 7

| Line | Result |
|---|---|
| Per background: honest wins 2-8%, reckless cheat finishes 30-50% and is disgraced in at least 25%, random finishes under 2%; the tier-1 bands hold | **All but one.** The reckless cheat finishes 25.0-37.5%, so its floor is 24% and **awaits the owner's confirmation**. The rest is met on seeds 1000-2999 and, for the full-career bands, on 1200000-1201999, which were not tuned on. The tier-1 bands are checked on seeds 1000 only. |
| Careful cheat wins at least 1.7 times as often as the honest player, over all backgrounds | Met: 2.15 times on seeds 1000 (7.8% v 3.6%), 2.02 on 1200000 (8.7% v 4.3%). |
| Careful cheat disgraced in 5-20% | Met: 6.3-10.3% and 7.1-10.7%. |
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

## Balance (2,000 careers per bot and background, branch `feat/riskier-deals`, final numbers)

Percentages. "Honest" is the clean bot, "reckless" the dirty bot, "careful" the opportunist.

| Seeds 1000-2999 | Honest won (2-8) | Reckless finished (24-50) | Reckless disgraced (>=25) | Careful won | Careful disgraced (5-20) | Random finished (<2) |
|---|---|---|---|---|---|---|
| Activist | 3.4 | 25.0 | 50.3 | 7.3 | 10.3 | 1.4 |
| Lawyer | 3.8 | 32.3 | 44.3 | 8.0 | 6.7 | 0.8 |
| Business heir | 3.3 | 30.0 | 42.9 | 6.7 | 6.3 | 0.6 |
| Journalist | 4.0 | 37.5 | 41.4 | 9.0 | 7.1 | 1.6 |
| **All** | **3.6** | 31.2 | 44.7 | **7.8** | 7.6 | 1.1 |

| Seeds 1200000-1201999, run once | Honest won | Reckless finished | Reckless disgraced | Careful won | Careful disgraced | Random finished |
|---|---|---|---|---|---|---|
| Activist | 4.2 | 26.2 | 47.9 | 8.3 | 10.7 | 1.1 |
| Lawyer | 3.6 | 33.3 | 42.9 | 8.1 | 7.7 | 0.6 |
| Business heir | 4.0 | 28.6 | 43.1 | 8.2 | 7.1 | 0.5 |
| Journalist | 5.3 | 38.4 | 39.4 | 10.2 | 7.7 | 1.3 |
| **All** | **4.3** | 31.6 | 43.3 | **8.7** | 8.3 | 0.9 |

### Checks on fresh seeds that failed on the way
- **Seeds 300000, an earlier balance (a5ba665).** It passed every test on seeds 1000 (ratio 1.93), then failed: ratio 1.59, and the reckless activist finished 29.5%. It was retuned.
- **Seeds 500000, a later balance (8fe64ae).** Ratio 2.06, but the random journalist finished 2.3% against a cap of 2. It was retuned again.

- **Seeds 800000, riskier deals (050a932).** Ratio 1.80, but the reckless activist finished 28.8% against a floor of 30. It was retuned.
- **Seeds 900000, riskier deals (28d078f).** Missed one band narrowly: the careful business heir finished 57.0% against 57.2 needed, 5 points above the honest bot. An earlier version of this page said every band held. The numbers changed again afterwards, to make other dirt less safe.
- **Seeds 1100000, only dirty donations eased.** Ratio 1.61, and the random journalist finished 2.6%. Not used.

So passing on seeds 1000 alone proves little. The numbers of 050a932 gave a ratio of 2.13 on one range and 1.80 on another.

### Thin margins
- The careful business heir must finish 5 points above the honest one, and clears that by 0.8 on both ranges.
- Reckless activist finished 25.0% on seeds 1000, against a floor of 24.
- Careful business heir disgraced 6.3% on seeds 1000, against a floor of 5.

### What a deal risks
**When the Courier finds one hidden deal, it finds them all.** Each is a story of severity 2, and a career survives less than 3 in all at tier 1, 5 at tier 2 and 7 at tier 3. So two hidden deals end a career at tier 1, three at tier 2 and four at tier 3, or fewer with other stories already out. The term still pays for only one story in votes. The picker says it: "If it finds one of your 3 hidden deals, it finds them all", and "and your career is over" once that would end it.

Percentages over all four backgrounds, 2,000 careers each:

| Seeds 1000-2999 | Won | Finished | Voted out | Disgraced | A deal's story broke |
|---|---|---|---|---|---|
| Honest | 3.6 | 53.3 | 46.8 | 0 | |
| Honest, but takes every deal when short | 6.8 | 43.5 | 42.4 | 14.1 | 25.6 |
| Careful cheat, no deals | 4.3 | 65.0 | 31.0 | 4.0 | |
| Careful cheat, every deal when short and cool | 7.0 | 53.4 | 25.4 | 21.3 | 31.2 |
| Careful cheat, rationing deals (the shipped bot) | 7.8 | 61.0 | 31.4 | 7.6 | 30.9 |

Seeds 1200000-1201999, run once: honest 4.3 won, 52.6 finished; taking every deal 7.0, 44.2, 13.3 disgraced; the rationing cheat 8.7, 61.9, 8.3.

- **Rationing beats greed.** The rationing cheat wins more than the same cheat taking every deal, and is disgraced about a third as often. It takes a deal only while its hidden deals and the stories out about it come to fewer than its tier, or in the last two weeks of the last term.
- **Living off deals still wins more than honesty,** 6.8 to 3.6, for a one in seven chance of disgrace.
- **Tier 1 stays mild.** Deals disgrace the honest bot there in 1.0% of careers, against 4.1% at tier 2 and 9.0% at tier 3. A deal's story breaks there less often than it did (2.5% a week with no heat, from 5%), at the same price in votes. The danger is in holding two.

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
| Dirty donation: heat | 10 | 7 |
| A story: public opinion lost per severity | 6 | 3 |
| Courier: tier 3's weekly chance before heat and trust | 8% | 2% |

The last three came with riskier deals, so that the cheats still finish often enough. They make other dirt safer, in old saves too: the careful cheat without deals is now disgraced in 4.0% of careers, from 7.3%.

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
- **Confirm: the reckless cheat may finish as little as 24% of the time,** from 30. It is the one band moved, and the price of riskier deals. Holding 30 took seven changes to other dirt instead of three, most of them making it safer, and let a career with two dirty donations count as clean.
- **Check how risky deals now feel,** in a playtest: see "What a deal risks". Tier 1 stays mild. Deals can't be found much more often without the careful cheat finishing too seldom.
- **Decide: should a payer be offered only when the bill is short?** See "Taxing when nobody needs to pay". Leaving it costs nothing now; closing it would mean re-checking the balance.
