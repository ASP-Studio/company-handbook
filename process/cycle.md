# The app cycle

One app goes through these stages in order. Each stage ends by updating `apps/<app-id>/status.md` and writing a handover entry. Gates are marked ⛩.

| # | Stage | Who | Output | Status value |
| --- | --- | --- | --- | --- |
| 0 | Start | Director gives a short instruction | App folder and register row | `researching` |
| 1 | Idea research | Market scout | `research.md` with 3 ideas | `researching` |
| 2 | ⛩ Gate 1 + 2: concept, monetization, budget | Director | Recorded decision | `gate-1-2` |
| 3 | Design options | Designer | 2–3 design options as pictures | `designing` |
| 4 | ⛩ Design Gate | Director | Chosen option | `design-gate` |
| 5 | Build | Builder | Working app from the shared template | `building` |
| 6 | Checks and listing | Checker, then Store and compliance | Test results, screenshots, listing, privacy policy, policy answers | `checking` |
| 7 | ⛩ Gate 3: pre-release | Director | Approval, tester service chosen | `gate-3` |
| 8 | Upload to closed testing | Release, plus Director steps in Play Console | App on the closed testing track; **monthly milestone reached** | `closed-test` |
| 9 | Closed test, 14 days | Paid testers; Coordinator tracks the dates | Test complete | `closed-test` |
| 10 | Production access application | Director, with answers drafted by Store and compliance | Application sent to Google | `production-review` |
| 11 | Live | Director presses publish | App public on Google Play | `live` |
| 12 | ⛩ Gate 4: keep, tune or retire | Analyst prepares; Director decides | Decision | `gate-4`, then `passive`, `tuning` or `retired` |

Other status values: `paused` (waiting for the Director, a usage limit or Google) and `rejected` (stopped at a Gate).

## Timing

- Stages 0 to 8 take about **2–3 weeks**, mostly waiting for Gate answers and usage limits.
- Stages 9 to 11 take about **3 weeks** more: 14 days of testing, then Google's review.
- Gate 4 happens about **30 days after going live**, or earlier if the Director asks.
- The next app's stages 0 to 8 can run while the previous app is in stages 9 to 11.

## Director's time per app

About 1–2 hours in total: four Gate packets, ordering testers, and a few steps in Play Console. Every Director step comes with a numbered guide.

## Folder for each app

```
apps/<app-id>/
  status.md       current stage, Gate answers, key dates
  handover.md     one short entry per finished stage
  research.md     ideas and market notes
  design/         design options and the chosen one
  store/          listing text, screenshots, policy answers
  gates/          the Gate packets as sent to the Director
  app/            the app's source, copied from app-template/ at the build stage
```

The shared template is `app-template/` (see its README). Cloud builds are set up in `codemagic.yaml`, with two workflows per app: `<app-id>-check` and `<app-id>-release`. Privacy policies are published from `docs/privacy/<app-id>.md` on GitHub Pages.

## First upload of a new app

Google requires the Director to create each new app in Play Console before the first upload. The Release agent prepares a step-by-step guide for this at stage 8.
