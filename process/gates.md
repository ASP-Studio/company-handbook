# The five Gates

A Gate is a point where work stops until the Director decides. Every Gate packet follows the same shape:

1. **One-screen summary**, readable on a phone: what is being decided, the recommendation, and what it costs.
2. **Options**: at most three, each with one line on the trade-off.
3. **Details** below, for when the Director wants them.

The Director answers in the session in plain words:

- **Approve**, or **Approve option B**
- **Approve with changes: …**
- **Reject: …** (the app stops, and the reason is recorded)
- **Question: …** (work stays paused until it is answered)

The Coordinator records the answer word for word in `apps/<app-id>/status.md`, with the date. Packets are saved in `apps/<app-id>/gates/`.

## Gate 1 + 2: concept, monetization and budget

- **When**: after idea research.
- **Packet** (`templates/gate-1-2.md`): three app ideas, each with the problem it solves, the competition, why a new app can win, the suggested monetization, and a difficulty rating. Plus the expected spend for this cycle.
- **Director decides**: which idea, which monetization, and approves the spend.
- **Time**: about 15 minutes.

## Design Gate

- **When**: after the designer prepares options.
- **Packet** (`templates/design-gate.md`): 2–3 design options shown as pictures: the main screen, the key action and the store icon, with one line on each.
- **Director decides**: one option, or a mix ("A with C's colours").
- **Time**: about 10–15 minutes.
- **Optional later**: once the house style is settled, the Director may allow apps that simply reuse it to skip this Gate.

## Gate 3: pre-release

- **When**: after the build, the checks and the store listing are ready.
- **Packet** (`templates/gate-3.md`): does the app match the approved design; test results in plain words; the store listing (title, short and full description, screenshots, icon); price and ad disclosures; privacy policy; Google Play policy answers; the recommended tester service and its price.
- **Director decides**: approve the listing and order the testers, or request changes.
- **Time**: about 20–30 minutes, plus ordering testers.

## Gate 4: keep, tune or retire

- **When**: about 30 days after going live.
- **Packet** (`templates/gate-4.md`): installs, ratings and reviews, ad and sales income, crashes, and a recommendation.
- **Director decides**:
  - **Keep** as is, in passive maintenance
  - **Tune**: approve a specific update or a small marketing test, with its cost
  - **Retire**: unpublish the app
- **Time**: about 10 minutes.
