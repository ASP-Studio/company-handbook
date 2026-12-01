# Phase 2: the shared app template and build setup

Started 2026-12-01 on the Director's instruction "start phase 2".

## What Phase 2 delivers

1. **The shared app template** in `template/`. Every new app starts as a copy of it. It already contains:
   - the app frame: title bar, main area, settings button, and one banner ad strip at the bottom
   - colours built from one accent colour, in light and dark mode (follow the phone, or chosen in Settings)
   - a Settings screen: theme, the "remove ads" purchase (can be switched off per app), restore purchase, privacy policy link, open-source licences, version
   - banner ads with Google's own test ads by default; no ad during the very first use of the app; the privacy consent message Google requires in some countries
   - the one-time "remove ads" purchase through Google Play billing, which takes effect straight away and is restored after reinstalling
   - simple saving of settings and user data on the phone only
   - automated tests, and store screenshots produced by the tests in light and dark mode
2. **The build setup** in `codemagic.yaml` at the top of the repository:
   - **app check**: runs the tests, checks the code, builds a test version of the app and keeps the screenshots. Runs for one app, chosen by its folder (the Builder sets the default folder to the app currently in build).
   - **app release**: builds the signed app bundle for Google Play. Used only at stage 8, after Gate 3.
   - **make upload key**: a one-time job that creates the company's upload key inside Codemagic, so no key ever passes through this repository or a chat.
3. **A privacy policy template** in `docs/`, ready for GitHub Pages.
4. **A guide for the Director** (`process/guides/phase-2-codemagic.md`) to connect Codemagic to this repository and run the first check. No payment is needed: the work stays inside the free build minutes.

## Fixed choices

| Choice | Decision | Why |
| --- | --- | --- |
| App technology | Flutter 3.47.9 (Google's toolkit for apps), Material Design 3; Android 16 (API 36) target, as Google Play requires since 31 Aug 2026 | Codemagic supports it best; its tests can draw the screens without a phone, which gives store screenshots cheaply; one well-known toolkit for every app |
| Where each app's source lives | `apps/<app-id>/app/` | Next to the app's records, as `process/cycle.md` planned |
| App identifiers on Google Play | `com.aspstudio.<shortname>` | Permanent once published; neutral and brand-based |
| Ads | Google AdMob banner only; Google test ads until release | Charter and house style |
| Secrets | Only in Codemagic's encrypted settings | CLAUDE.md rule 5 |

## What the Director will need to do

- **Now (Phase 2):** connect Codemagic to this repository and press one button to run the first check. About 10 minutes, free.
- **Later, at stage 8 for the first app:** AdMob account, Google Play developer account (the $25 fee, if not yet paid), and the upload key. Each comes with its own step-by-step guide at that time.

## Status

See the last section of this file, updated at the end of each Phase 2 step.

| Date | Step | Result |
| --- | --- | --- |
| 2026-12-01 | Plan written; template build started | — |
| 2026-12-01 | Template built in `template/`, `codemagic.yaml`, privacy policy template | Done by the Builder: 30 tests and analysis pass here; APK/AAB build not yet run (needs Codemagic). See `template/README.md`. |
| 2026-12-01 | Coordinator review | Re-ran analysis and the 30 tests: all pass. No secrets in any file. Codemagic set to its free Mac machines (free minutes do not cover Linux). Director guide written: `process/guides/phase-2-codemagic.md`. |
| 2026-12-01 | First App check in Codemagic | Director: "first check passed". Codemagic connected; the template builds into a real Android app. **Phase 2 complete.** Signing, AdMob and Play account are set up at stage 8 of the first app. |
