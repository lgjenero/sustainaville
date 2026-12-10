# Who pays? A public budget

Date: 2026-12-10. Status: draft, awaiting owner approval. Builds on `2026-12-10-places-design.md`.

## 1. Why
The owner wants taxes and subsidies whose effects follow reality: taxing the rich and taxing the poor land differently, some taxes cut pollution themselves, and a fuller public purse pays for green technology.

It also fixes a measured fault. The game says dirty tools are what work and winning clean is barely possible. Today a careful cheat wins 5.7–6.0% of careers and an honest player 4.9–5.8%. Winning depends on the final world score, and dirt buys elections but not score: past tier 1 an honest player passes 98–99% of their bills. Every clause already shows a cost, but passing a bill never charges it.

## 2. Goals
- An ambitious green bill has to be paid for, and the player chooses who pays.
- Taking a corporate deal lets the player pass a greener bill than honest money can. Its price is scandal and debt.
- Who a tax angers is shown before it is chosen.
- A careful cheat wins about **twice** as often as an honest player, and is disgraced far more often.

**Not goals:** tax rates, debt, interest, or a weekly budget screen. Meetings stay the heart of the game.
**Would be a failure:** a spreadsheet; one funder that is always right; the game lecturing about tax.

## 3. Approaches
- **A. Bill by bill (chosen by the owner).** The choice sits on the bill that needs it, next to the places it will anger.
- **B. Once per term.** Closer to a real budget, but three decisions a career, and the temptation arrives before the bills do.
- **C. A full treasury.** Most realistic, but crowds out the meetings.

## 4. Rules
All numbers are starting tunables.

### 4.1 The pot
Public money in points, separate from campaign money (`$k`) and never convertible. Each week the pot gains **4**; it holds at most **12**. It starts at 0 each term (tier), so the first week has 4 and a later player bill usually finds 4–8. Nothing carries over a promotion. Only the **player's own bills** draw on it. Crisis bills come from emergency funds, and rivals find their own money. Riders keep costing campaign money, as today.

A bill's **cost** is the sum of its clauses' costs. It is charged only if the bill passes; a failed bill costs nothing and nobody is taxed.

### 4.2 What clauses cost
Today many of the greenest clauses are free, so prices would not bite. Clause costs are revised to 0–5, so that cost follows ambition: closing a plant means paying off its workers, and a rule needs enforcing. The greenest legal bill of a typical template should cost about 10–13, and a middling one 5–7. Clauses that are themselves taxes or charges (carbon levy, congestion charge, windfall tax and the like) have a **negative** cost and help pay for the rest; tax cuts cost money. If a bill's cost comes out below zero, the pot gains the difference, up to its maximum. Such a clause and a funder can be used together: that is simply more tax. Costs are set by a formula on what a clause does, then corrected by hand. Subsidies (heat pump grants, retrofits, new rail) are simply clauses that cost money: a fuller pot buys a greener place.

### 4.3 Who pays
On their own bill the player may pick **one** funder, any time in the actions phase, free and changeable, as with a site. They may pick one even when the pot would cover the bill: whatever is left over stays in the pot.

| Funder | Raises | If the bill passes |
|---|---|---|
| **Nobody** | 0 | |
| **Tax the wealthy** | 4 | Wealthy places' mood −20. Jobs −1. Donors give a third less for the rest of the term. |
| **Tax fuel** | 6 | Emissions −2, cost of living +2. Poor places' mood −15, middling −8. |
| ...with a **rebate** | 4 | Emissions −2. Poor places' mood −5, middling −8. |
| **Tax everyone** | 6 | Every place's mood −8. Public opinion −2, cost of living +1. |
| **A corporate deal** | all of the shortfall | Severity 2 evidence of a new kind, heat +10, and a debt to the donor. Nobody is taxed. |

- **Wealth** is a new fixed trait of a place: *wealthy* (Sutton, the moor villages, the capital), *poor* (Riverside, Hillcrest, Hollow Moor, Carrow), *middling* (Market Row, Saltmouth, Kingsford, the uplands, the northern cities).
- **Moods** change only at this term's places, and add to whatever the bill's site does there. A tax is not a burden: it can't make a place organise unless something was also built there.
- **Donors giving less** lasts until the term ends and does not stack.
- **The rebate** costs 2 of the 6. Poor households get their money back but still half-believe they are paying, as in Canada, so some anger remains.
- **Councillors** react to the tax as they would to a clause: each tax carries issue tags (tax, business, cost of living, emissions) and moves their lean by the same sum. This counts in estimates. The deal is secret, so it moves nobody: it buys an easier vote as well.
- **The deal** needs a dirty donor serving in this term, met or not; each can fund one bill a term. It gives no campaign money and does not use up their ordinary donation. The debt is the existing favour owed to a donor, and breaking it costs what it costs today. It leaves only its own evidence, and the Courier gets its own headlines for it. Like other evidence it can break into scandal, and it counts against a clean win.

### 4.4 When it doesn't fit
The vote can't be called while the bill costs more than the pot plus the funder. The player can always **drop clauses** here, free, down to one, as cutting in a meeting already allows. That needs no drafting power, so it works at tier 1. No clause costs more than 5 and taxing everyone raises 6, so a bill can always be made to fit. The choice of funder is kept when a meeting or a redraft changes the bill, and the fit is checked again at the vote.

### 4.5 Old saves
A career saved before this has no pot and plays on as it was: nothing is charged and no funder is offered, through to its ending. It shows no public costs. Clause effects are not changed by this design, only costs.

## 5. What the player sees
On the bill, under the site picker:

```
 WHO PAYS?            Costs 9   Pot 4   Short by 5
 (o) Nobody yet
 ( ) Tax the wealthy  Raises 4  Still short by 1
       Sutton furious. Donors give less. Jobs -1
 ( ) Tax fuel         Raises 6  Leaves 1
       Emissions -2, cost of living +2. Riverside, Hillcrest angry
   [ ] Pay a rebate   Raises 4 instead. Riverside, Hillcrest calmer
 ( ) Tax everyone     Raises 6  Leaves 1
       Every place a little angry. Opinion -2
 ( ) Kessler Homes    Pays it all
       No tax. You'll owe them, and the Courier may look into it
 Drop a clause
```

- **Election cost** is shown on each row as votes, using the sum the election uses, as the site picker does.
- **Bill card:** "Short by 5 · Who pays?" opens this. "Go to the vote" says why it is off.
- **Week screen:** the pot. **Drafting:** the running cost beside the clauses.
- **Recap:** who paid and what it did. **Ending:** beside "Who lives with it", "Who paid for it", up to three plain lines.
- **Meetings:** a councillor may mention the tax as they would a clause. They never know about a deal.
- **Codex:** two or three sourced entries (the gilets jaunes; a real case of companies paying for public works in return for favours). The owner reviews them.

## 6. Constraints
- Pure-Dart sim, deterministic by seed; content in JSON with the validator extended.
- Every row works at 375×667 with text scale 1.5 and with a screen reader.

## 7. Done when
- Over 2,000 careers for each of the four backgrounds: honest wins 2–8%; the reckless cheat still finishes 30–50% and is disgraced in at least 25%; random finishes under 2%; the tier-1 bands hold.
- Over all backgrounds together, **the careful cheat wins at least 1.7 times as often as the honest player**, and is disgraced in 5–20% of careers.
- Each of the four funders is picked in at least 10% of the player's funded bills by some bot that chooses on votes or score. No bot picks one funder more than 80% of the time, except cheats and the deal.
- An M4 save and a places save both load and finish. A macOS playthrough taxes someone, sees it in the recap, and sees who paid in the ending.

If the 1.7 target can't be reached within the other bands, stop and bring the owner the numbers.

## 8. Left to the builder
Code structure, exact copy, bot logic, each clause's new cost, each tax's tags, and any tunable here that the bands require moving.
