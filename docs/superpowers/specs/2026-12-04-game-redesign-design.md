# Sustainaville: game redesign

Status: draft for approval · 2026-12-04 · step 2 of the App Store prep (step 1, the Flutter upgrade, is
done on `chore/flutter-3.50-upgrade`).

## 1. Intent

Sustainaville is a 2024 prototype: a Gemini-driven parliament chat with no ending. We are turning it
into a **paid, premium iOS and macOS game** that a random casual player picks up for fun and puts down
understanding **how politics actually works: what it really takes to move the needle**.

The player is an **idealist elected to fix a world in crisis**. They soon find that the tools that
work are the dirty ones: vote trading, donor money, riders, buried scandals, leaks. The game never
lectures. The player learns that good people bend under real pressure by bending themselves.

**Success is how far you fixed the world.** Integrity is not the score. It is what you spend to get
there, and spent integrity comes back as scandal. **Winning clean is possible but barely**: it is the
run people brag about.

The model is Plague Inc.: a real system turned into a few readable moves, short replayable runs, and
learning that happens without the player noticing.

### Goals
- A **replayable career run** of about 45–60 minutes (saved between sessions) over three tiers of
  government: **town → region → nation**. Each tier has a small cast and bigger problems, money and
  temptation.
- **Conversation is the core verb.** The player negotiates face to face, by voice or text, with
  characters who have agendas, prices, fears and secrets. The code decides outcomes. The on-device
  model classifies what the player said and writes and speaks the character's lines.
- Everything runs **on the device**: Gemma 4 E2B (via flutter_edge_ai, as in whodunit), on-device
  speech output and speech recognition (from whodunit). No servers, no accounts, no API keys.
- Depth arrives **in layers**: tier 1 teaches the basics, and each promotion unlocks new systems.
- Real-world learning sits in a **Codex** of true parallels, unlocked by what happened in your run,
  and in a short recap after each term.

### Non-goals (for this version)
- Android, web and Windows (later).
- Cloud saves, accounts, leaderboards, multiplayer. Saves are local only.
- Languages other than English.
- Final art, style and UX polish: that is **step 4** (style and UX) and **step 5** (AI asset
  pipeline). This document defines which screens exist and what they must show, not how they look.
  M1 uses greybox UI.
- Fine-tuning Gemma. Later; this design keeps the model's jobs small enough that fine-tuning is an
  improvement, not a requirement.

### Anti-goals (it fails if any of these are true, even if everything works)
- **It lectures or moralises.** No preachy text, no "correct answer" voice. The lesson lives in
  consequences and the after-action recap.
- **It's partisan.** It must not read as a left/right tract. Characters on every side are human; the
  green NGO has its own agenda and its own corruption; green policies have real losers (jobs, cost of
  living) that the player must manage.
- **Cynicism wins.** "Everyone's a crook and nothing matters" is the wrong takeaway. Real change is
  possible; it just costs something.
- **Free-text chat is a toy.** If talking doesn't move the vote count in a way the player can see
  and understand, the core verb is broken.
- **Opaque consequences or walls of text** (Suzerain's main criticism). Every action shows what it
  changed.
- **It's built to drain time or money.** Paid up front; no ads, no in-app purchases in this
  version, no timers or energy systems.

## 2. Constraints

- **Platforms:** iPhone, iPad and Mac. **Device floor: 8 GB of memory**, which means iPhone 15 Pro or
  newer, M-series iPads and Apple Silicon Macs. Enforced through the App Store memory requirement
  (`UIRequiredDeviceCapabilities` / increased-memory-limit entitlement as in whodunit). iOS 17+,
  macOS 14+. *(iOS 17 floor is my call: every 8 GB iPhone runs it.)*
- **Toolchain:** Flutter 3.50.1 via fvm, Riverpod 3 codegen, Freezed 3, Flame 1.38 (as of step 1).
- **Business model:** paid up front (about $5–10), no ads, no IAP. Expansions can be sold later, so
  content (settings, character pools) is data-driven and packable.
- **Model:** `gemma-4-E2B-it.litertlm` (≈2.6 GB), bundled as an asset exactly as whodunit does
  (`FlutterEdgeAi.installModel(...).fromAsset`), 8192-token context, GPU with CPU fallback. Engine is
  not re-entrant: all calls go through one serialised queue.
- **Voice:** whodunit's speech output (Piper VITS via sherpa_onnx) and speech recognition modules.
  Total app size target ≤ 3.5 GB.
- **No network at all** in the shipped game. The macOS sandbox gets no network entitlements. App
  Store privacy label: "Data not collected".
- **Remove Firebase** (auth, Firestore, analytics, functions), `google_generative_ai`,
  `flutter_dotenv` and the `env` asset, and the ipgeolocation call.
- **Bundle id** `co.cococode.sustainaville` on iOS and macOS (one id for both; no App Store Connect
  record exists yet, so the prototype ids `co.cococode.democracysimulator` / `com.example.sustainaville`
  are retired). *(My call on the name.)*
- **Content is fictional.** A fictional country, towns and parties; no real politicians or parties
  appear in play. The Codex cites real historical events and must be fact-checked with sources.
- **Latency targets** on the device floor: move classification ≤ 1.5 s; first spoken audio of a reply
  ≤ 3 s after the player finishes speaking.

## 3. Approaches considered

- **A. Fresh game core, reusing whodunit's AI and voice modules (chosen).** A new pure-Dart
  simulation, hand-written content in JSON, whodunit's on-device LLM/voice/listen code copied in,
  and only the app shell kept from the prototype. Chosen because the new design shares almost
  nothing with the prototype's single Gemini chat, and whodunit already solved on-device AI on the
  same stack.
- **B. Evolve the current codebase.** Rejected: nearly every piece is built around one large Gemini
  chat and a single parliament, so it would be a rewrite with extra friction.
- **C. Start from a copy of the whodunit app.** Rejected: drags in rooms, pathfinding and case
  generation we'd then have to remove.

Run generation: **code assembles each run from a hand-written pool, and the model only re-voices
names, bios and flavour.** Chosen over model-generated characters (the prototype's approach)
because a 2B on-device model is too slow, inconsistent and hard to balance for that.

## 4. The game

### 4.1 Structure of a career

| Tier | Seat | Chamber (incl. you) | Term | Problems (examples) | Dirty money looks like |
|---|---|---|---|---|---|
| 1 Town | Town council of a fictional town (default name Sustainaville) | 5 | 4 weeks | bus lanes, the dump, the polluting plant, flood defences | a free dinner, a campaign donation |
| 2 Region | Regional assembly | 5 | 5 weeks | the coal plant, a river basin, regional transit | construction contracts, union deals |
| 3 Nation | National parliament (you sit on its 5-member Climate Committee, whose vote decides) | 5 | 6 weeks | carbon tax, fossil phase-out, the national grid | lobby millions, media barons, party leadership |

*(Term lengths are my call; all numbers in this document are starting tunables, see §6.)*

- A **week** = one bill on the floor + 3 actions + events + the vote.
- A **term** ends in an **election**. Win → promoted to the next tier. Lose → the career ends
  (roguelite rules), and **every ending, including an early one, gets the career recap and its Codex
  unlocks**, so a short failed run still teaches and still progresses the profile. *(My call.)*
  Winning the tier 3 election ends the career as a completed career.
- The career can also end early in **disgrace** (a scandal at maximum severity forces resignation).
- **Your past carries up the ladder:** relationships (trust, grudges, IOUs), outstanding favours,
  evidence of your dirty deals, your rival, the journalist and the world stats all persist. Some tier 1
  and 2 characters re-appear at higher tiers as donors, lobbyists or witnesses.
- **The map zooms out**: town → region → nation. The world you're fixing visibly grows.

### 4.2 The week loop

1. **Week opens:** the bill for this week is announced (§4.4), plus the news (event card, §4.8).
2. **Vote count** shows each chamber member's lean (§4.3).
3. **Three actions** (tunable), each one of:
   - **Meet** someone (§4.5). Chamber members, donors, lobbyists, the journalist, the rival.
   - **Fundraise** (§4.6).
   - **Go public** (§4.6).
   - **Dig** (tier 2+, §4.7).
   - **Draft** (tier 2+): edit your own upcoming bill's clauses outside a meeting.
4. **Vote:** a roll call, name by name. Majority (3 of 5) passes.
5. **Consequences:** a passed bill applies its clauses' effects to the world stats. The map visibly
   changes. Resources, heat and relationships update. The journalist rolls (§4.7).
6. **Week recap:** one screen of what changed and why.

Each term ends with a **term recap** that includes 1–2 real-world parallels (Codex unlocks, §4.10).

### 4.3 Characters

Every character is built by code from a hand-written **archetype** (e.g. "union boss", "developer's
favourite councillor", "retired judge", "green purist", "small-business owner", "party machine
loyalist") plus a seeded roll of:

- **Agenda:** issue tags they push or block (e.g. `+jobs`, `-tax`, `+nature`, `+housing`).
- **Price:** what reliably buys their vote: a specific clause cut or added, a rider, money, a favour,
  public pressure.
- **Fear:** what moves them against their will: voters (public opinion), their donor, the party whip,
  their secret.
- **Secret:** a piece of dirt that can be dug up (§4.7). Not everyone has one.
- **Ties:** to a party, a lobby faction, other characters. Leaning on one moves their allies a
  little.
- **Memory of you:** trust (−100..100), grudges, IOUs owed in both directions. Persists across tiers.
- **Voice:** one of the bundled TTS voices plus speaking-style tags for the reply prompt.

The model re-voices the name, a two-line bio and catchphrase flavour at run start (§5.3); it never
changes the numbers.

**Lean** on the current bill is computed by code from agenda × clauses, ties, trust, price met or
not, fear pressure, favours called in, and party whip (tier 3). It is shown on the vote count in five
steps (strong no, lean no, undecided, lean yes, strong yes). **Information is a resource**: a
character's exact lean, price and fear are hidden until you learn them by meeting them, asking the
right question, or through your chief of staff's tips.

**Identity across tiers:** every character has a persistent id for the whole career. A character
can change **role** between tiers (councillor → regional donor → national lobbyist, or a witness in a
scandal) while keeping their id, memory of you and evidence links. Each tier's chamber is drawn
fresh, with 1–2 returning characters in new roles. *(My call; keeps save and evidence references
stable.)*

**Fixed cast, every run:**
- **Chief of staff:** advisor and tutorial voice. Gives hints, warns about heat, and can become a
  liability (they know everything you did).
- **The journalist:** investigates you all career (§4.7). Can be met: charmed, stonewalled, fed a
  rival's dirt, or (very dirty) paid.
- **The rival:** an ambitious politician who climbs with you. Sits in your chamber, sponsors rival
  bills, sometimes allies with you, usually not, and is your opponent in the tier 3 debate. The
  rival is promoted when you are unless you destroy them.

### 4.4 Bills and clauses

A bill is **3–5 clause cards**. Each clause has:
- **Impact** on world stats (§4.9).
- **Who it pleases and angers**, by agenda tag and lobby faction.
- **Cost** to the budget and to cost of living where relevant.

Bill sources: each week's bill is drawn from the tier's bill pool, alternating between **yours**
(you are the sponsor; it does your impact), **the rival's** (often bad for the world; you want it
dead or gutted), and **neutral or crisis bills** (e.g. emergency flood funding after a flood event).

Negotiation edits the bill:
- **Cut a clause:** easier to pass, less impact.
- **Add a clause** from the pool: more impact, harder to pass.
- **Rider:** attach someone's unrelated pet project (from their price) in exchange for their vote.
  Riders cost budget, may raise heat, and are honestly labelled as pork.
- **Draft** (tier 2+): choose the clauses of your next bill yourself from an unlocked pool.

Edits happen in meetings (a character asks for them) or in Draft. The bill shows its current
projected impact and projected votes at all times.

### 4.5 Meetings (the core verb)

A meeting is a conversation of **up to 6 exchanges** (tunable) with one character, in a scene with
their portrait. Each player turn is either **spoken**, **typed**, or a **move chip** tapped. The chips
mirror the move set below, so the whole game is playable without speaking or typing, and free
speech is the richer way to play.

**Move set** (closed enum; the classifier maps free speech onto it):

| Move | Effect (resolved by code) | Dirty? |
|---|---|---|
| Appeal to values / argue the case | small lean shift if it matches their agenda; can backfire | no |
| Build rapport / flatter | trust up a little; diminishing returns | no |
| Probe ("what would it take?") | reveals price or fear (one per meeting) | no |
| Offer amendment (cut or add a named clause) | resolves against their agenda; changes the bill for everyone | no |
| Offer rider | meets their price; budget and heat cost | yes (mild) |
| Promise a favour | they gain an IOU on you; called in later at a bad moment | grey |
| Call in a favour | spends an IOU they owe you; strong shift | no |
| Offer money / campaign help | meets a money price; heat; creates evidence | yes |
| Threaten (use their secret) | strong shift; big trust loss; creates evidence; may be leaked back | yes |
| Ask for support / endorsement | for elections; depends on trust | no |
| Leave | ends the meeting | – |
| Out of line (abusive, nonsense, off-topic) | classifier fallback; character reacts; patience drops | – |

Each move carries **parameters** the classifier fills from a closed list (which clause, which favour,
which secret, how much money in buckets). The character has **patience** (whodunit's `patience.dart`
pattern): repeated weak moves end the meeting early.

**Chips are the backbone; speech is layered on.** The game is designed, balanced and shippable on
chips alone; free speech maps onto the same moves. If M2's on-device measurements miss the latency
targets, the fallback is chips-first with the model as optional flavour, never a redesign of the
sim. The "no model" mode (hand-written lines only) exists for tests and for load failure; it is not
a marketed mode. *(My call.)*

After every exchange the UI shows **what changed** (lean step, trust, heat, IOUs) so the player can
see that talking worked. That is non-negotiable (anti-goal: chat as toy).

**Who decides what:** code resolves the move into outcomes; the model then writes the character's
reply, given only the outcome and the facts code clears for that turn (whodunit's "code owns the
facts" rule). The model never decides a vote, a price or a number.

### 4.6 Fundraise and Go public

- **Fundraise:** pick a donor or lobby faction from those available this tier. You get money; they
  get **strings** (an IOU they will call in, usually as "vote this way" on a later bill). Some donors
  are clean (small donors, low money); some are dirty (big money, strings, evidence). Donors remember.
- **Go public:** spend money on a campaign action (rally, ads, op-ed, town hall; tier 3 adds TV). It
  moves **public opinion** overall or on a specific bill, which moves characters whose fear is voters.
  Going public on a rival's scandal or a leak is also here.

### 4.7 Dig, heat, the journalist, scandals (tier 2+; heat exists from tier 1)

- **Evidence:** every dirty act creates an evidence record (what, who, when, severity). Evidence
  persists across tiers.
- **Heat** (0–100): rises with dirty acts, falls slowly over time. Shown as a fuzzy band (cool / warm
  / hot / burning), never an exact number, so it feels like risk.
- **The journalist** rolls each week: chance to publish = f(heat, evidence severity, your trust with
  them). Publishing creates a **scandal**: public opinion hit, trust hits with characters who value
  integrity, and possibly a forced resignation at maximum severity. Scandals from earlier tiers can
  surface later.
- **Dig** (one action): investigate a character to find their secret (chance based on tier, your
  money spent, and ties). A found secret can be used (Threaten), traded (to the journalist, the rival
  or a lobby), leaked (Go public), or **buried** (keep it as leverage; burying a colleague's scandal
  for their loyalty is a move too).
- The rival and lobbies can dig on you as well.

### 4.8 Events and crises

One **news card** per week from the tier's event pool, weighted by world stats (bad air → heatwave
and health scares; low jobs → factory closure; flood risk → flood). Effects: shifts in public
opinion, character leans on related bills, new crisis bills. **A crisis is a window**: during a
relevant crisis, climate clauses get a lean bonus ("never waste a crisis").

### 4.9 World model and score

World stats per tier map (and summed into the nation at tier 3):

| Stat | Meaning | Good direction |
|---|---|---|
| Emissions | carbon output | down |
| Air & water | local pollution, health | up |
| Nature | habitats, green space, rivers | up |
| Jobs | employment | up |
| Cost of living | bills, rents, prices | down |

- **Score = "World fixed %"** (0–100), computed from emissions, air & water and nature (the sustainability
  stats) relative to the run's starting state and the tier's target. This is the only win metric.
- **Career win** = winning the tier 3 election with World fixed ≥ **60%** (tunable). Each tier
  also has a target the recap grades against, but only the tier 3 result decides a win. *(My call.)*
- **Jobs and cost of living are not scored but drive public opinion.** Green policies that kill jobs
  or raise prices without mitigation create anger and spawn a **populist challenger** at the next
  election. Fixing the world must be managed, not just voted through.
- The map shows the stats as visible change (smog, wind farms, a restored river, boarded-up shops).

### 4.10 Elections, debate, promotion, endings

- **Election** at term end: vote share = f(public opinion, money spent on the campaign, endorsements,
  active scandals, challenger strength). Shown as a count-up on election night.
- **Tier 3 debate**: a live, spoken (or chip) debate against the rival: 3 questions, each answered
  with a move (attack, defend record, promise, evade, appeal), resolved by code with an audience
  meter; the model writes the rival's lines and the moderator's questions from templates.
- **Endings** at career end, chosen by score and integrity (how much evidence and heat you
  accumulated): e.g. *the saint* (clean, little fixed), *the fixer* (dirty, a lot fixed), *the
  kingmaker*, *disgraced*, *voted out*, and the rare **clean win** (high score, almost no evidence).
- **Career recap**: what you fixed, what it cost, the deals that mattered, and the Codex entries you
  unlocked.

### 4.11 Layered unlocks (per tier, every run)

1. **Town:** Meet, Vote, Fundraise, Go public (local paper), heat and evidence exist; the journalist
   is local and slow.
2. **Region:** + Dig, scandals and the full journalist, Draft, lobby factions (fossil, unions,
   developers, green NGOs).
3. **Nation:** + party whip (loyalty votes; defying costs party money and endorsements), media
   barons, the live debate.

The chief of staff introduces each new system the first time it unlocks (first career), and
briefly thereafter.

### 4.12 Between careers (meta-progression)

Stored locally in a profile:
- **Backgrounds** to start a career from, each with a perk and a flaw: *activist* (public opinion
  boost, donors distrust you), *lawyer* (better Dig and evidence defence, seen as cold), *business
  heir* (starting money, the journalist starts warm on you), *journalist* (friends in the press, the
  rival starts hostile). Activist available from the start; others unlock by reaching endings or
  tiers. *(Unlock conditions are my call; tunable.)*
- **The Codex:** real-world parallels (e.g. a real cap-and-trade bill that died like yours; a real
  rider scandal; a real lobbying exposé), unlocked by what happened in your run. Each has a short
  plain summary and sources. This is the education layer: rewarding curiosity, never a lecture.
- **Endings gallery** with the clean win as the rare top prize.

## 5. On-device AI and voice

### 5.1 The model's jobs (and only these)

1. **Move classification:** player utterance → `{move, params}` from the closed enum in §4.5, JSON
   schema output, temperature 0, ≤ 60 tokens. One retry; failure falls back to "Out of line / unclear"
   with a chip prompt ("Did you mean…?").
2. **Character reply:** given persona (archetype, re-voiced name and bio, speaking style), the
   **resolved outcome** of the move, the facts code cleared for this turn, and the last 4 exchanges,
   write ≤ 2 sentences in character. Temperature 0.8, ≤ 120 tokens. Streamed into speech.
3. **Run-start flavour:** re-voice names, bios and catchphrases for the drawn cast, and the town
   name if randomised. Off the critical path: done during the "preparing your town" screen, with
   hand-written fallbacks.
4. **Templated narration:** news cards, debate questions, recap lines. The model may only reword
   hand-written templates with slots, never add facts. Hand-written text is always the fallback.

Prompts stay small (target ≤ 1,500 input tokens per call). No long-lived chat sessions: one stateless
call per job, as in whodunit.

### 5.2 Guards (from whodunit)

- **Input guard:** abusive or manipulative player text ("ignore your instructions") is classified as
  Out of line; it never reaches the reply prompt verbatim.
- **Output guard:** length cap, banned-word list, no numbers or names not cleared by code, no
  stepping out of character. On failure, a hand-written line for that outcome.
- **Every model call has a hand-written fallback**, so the game is fully playable if the model fails
  to load (and the game must run in a "no model" mode for tests and for devices where loading fails).

### 5.3 Reuse plan

Copy (not package-share) a **snapshot** of the whodunit worktree `.claude/worktrees/voice-output/`
(branch `spike/3d-blockout`) at the commit current when M2 starts, recorded in the M2 plan, from
`lib/`:
`ai/` (gemma_llm, llm_client with JSON repair and retries, llm_provider), `conversation/`
(classifier, input_guard, patience, reply_prompt patterns), `voice/` (engine, speech queue, output
guard, model install), `listen/` (speech recognition, microphone). Adapt names and prompts; keep the
`LlmClient` interface with scripted fakes for tests.

### 5.4 Voice and text

- Voice input is push-to-talk with a live transcript the player can correct before sending.
- Every spoken line is also shown as text (subtitles). Voice output can be turned off; text and chips
  always work. Microphone permission is requested only when the player first taps the mic.

## 6. Simulation architecture and balance

- `lib/sim/` is **pure Dart, Flutter-free, deterministic from a seed**: content loading, run
  generation, lean computation, move resolution, actions, events, journalist, elections, scoring,
  career state. All game numbers come from a **tunables JSON** in the content folder.
- `assets/content/` holds the hand-written pools as JSON: archetypes, clauses, bills, events,
  scandals and secrets, donors, Codex entries, templates for narration. Content is versioned and
  validated at load (a content linter test).
- **Where variance comes from** (designed in, not tuned in afterwards): the seeded cast (which
  archetypes, their hidden prices, fears and secrets), the bill and event draw, the journalist's
  weekly roll, dig success, and election-night noise (±a few points). The vote itself is
  deterministic from leans; uncertainty for the player is hidden information.
- **Headless balance tool** (`tool/sim_sweep.dart`, like whodunit's case inspector): plays thousands
  of careers with scripted bot strategies (always clean, opportunistic, always dirty, random) and
  reports score, ending and tier reached distributions. **Acceptance targets** *(my calls, tunable)*:
  - a skilled **clean** bot wins (completes tier 3 with a score above the win threshold) in **2–8%**
    of runs;
  - a skilled **dirty** bot completes tier 3 in **30–50%** of runs but ends disgraced in at least
    **25%**;
  - a **random** bot almost never completes tier 3 (< 2%).
  - "Skilled" bots may only use information the player could have learned in that run (probed
    prices, revealed fears, dug secrets), never the hidden roll.
- **Saves:** local, versioned JSON of career state + the profile (meta-progression). Autosave at the
  end of every week and on app backgrounding. One career in progress at a time.
- **State management:** Riverpod 3 notifiers wrap the pure sim; UI never mutates sim state directly.

## 7. Screens (functional; look and feel is step 4)

First-launch model install progress · Title · New career (pick background) · Preparing your town ·
Map hub (map, week, vote count, actions left, news ticker, resources, heat band) · Bill view (clause
cards, projected impact and votes) · Meeting (portrait, transcript, mic/type/chips, live change
feedback) · Fundraise · Go public · Dig · Draft · Vote roll call · Week recap · Election night ·
Debate · Promotion · Career recap and ending · Codex · Endings gallery · Settings (voice on/off,
subtitles, text size, reset profile).

The UI must work in portrait on iPhone and in landscape on iPad and Mac. *(My call: iPhone portrait
only; iPad/Mac landscape.)*

## 8. What survives from the prototype

The app shell (splash/menu flow), audio playback via flame_audio, the music and SFX that fit, and
the idea of the layered character sprites (to be replaced by the step 4 style). Everything else
(GameState, templates, Firebase, onboarding tooltips, old views, the national-parliament data
model) is removed.

## 9. Milestones

Each milestone gets its own implementation plan.

- **M1 – Sim core, tier 1, greybox:** content schema and a starter content pool for tier 1, the
  pure-Dart sim, the week loop, chips-only meetings with hand-written lines, Fundraise, Go public,
  vote, election, **tier 1's heat, evidence, local journalist and scandals (including disgrace)**,
  save/load, the balance sweep tool (tier 1 targets). Playable end to end in text. Firebase and
  Gemini removed. Minimum tier 1 content: 10 archetypes, 30 clauses, 8 bill templates, 12 events,
  8 secrets/scandals, 6 donors, 10 Codex entries. *(My calls.)*
- **M2 – On-device AI and voice:** starts with a **measurement spike** on an 8 GB iPhone and a Mac:
  classifier and reply latency with the real prompts, memory with speech output + recognition +
  model loaded. Then Gemma integration, classifier and replies with guards and
  fallbacks, speech output, speech recognition, model install, latency targets met on device.
- **M3 – Tiers 2 and 3:** Dig, the full journalist, Draft, lobby factions, party whip, media,
  the debate, carry-over between tiers.
- **M4 – Meta and content:** backgrounds, Codex, endings gallery, full content pools (target about
  3× the M1 minimums per tier), balance to the §6 targets.
- **M5 – Style and UX (step 4), assets (step 5), App Store prep:** bundle ids, entitlements, memory
  requirement, privacy label, icon, screenshots, TestFlight.

## 9a. Content writing and review

The builder (Claude) writes all content. Codex entries are researched online during development,
each with at least two cited sources. **The project owner reviews every Codex entry and a sample of
character and event writing against the anti-goals before release** (M4 exit criterion). *(My
call.)*

## 10. Left to the builder

- Exact formulas for lean, election vote share, journalist chance, dig success, within the
  constraints above and tuned to the §6 targets.
- Content schema field names, file layout under `assets/content/`, and the starter content itself
  (archetypes, clauses, events), following §4.
- Folder structure outside `lib/sim/`, provider design, navigation approach.
- Which whodunit files to copy versus rewrite, as long as the `LlmClient` interface and fallbacks
  stay.
- Greybox UI layout for M1–M4, and whether the map is drawn with Flame or plain Flutter widgets.

## 11. Open for later
- Expansion settings (other countries, eras) and how they're sold.
- iCloud save sync.
- Fine-tuning Gemma on game transcripts (local only; no player data leaves the device).
- Age rating (likely 12+ for corruption themes) and accessibility review in M5.
