# app-001 Fair Spin: check results

**Date:** 2026-12-02
**Checked by:** Checker (Haiku), on branch ccr-a7c5de6c-gyjxed
**Build checked:** `apps/app-001/app/` as built by the Builder
**Overall:** No serious problem found in what can be checked here. Two small items go back to the Builder before Gate 3 (items A and B below). Several items can only be checked on a real phone or in Google Play and are marked as not checked.

## What was re-run here

- Code check (analysis): no issues found.
- Automated and screen tests: 51 passed, 0 failed. The one screenshot test is skipped on purpose and runs only in the check run.
- Store screenshots regenerated from the test: identical to the committed pictures, byte for byte. So the picture set is reproducible.
- The Android test build could not be run here (no Android toolkit). The Director's green Codemagic run covers it.
- Flutter 3.50.1 was not on the PATH. It was found at `/tmp/claude-0/fl/flutter` and used there. The repository was not changed by these runs; they used a copy in the scratchpad.

## Works correctly

| # | Item | Result | Note |
| --- | --- | --- | --- |
| 1 | Core function correct for normal, edge and wrong inputs | PASS | Spin is fair for 2 to 24 choices, the stop is always on the chosen slice, and too few, empty, duplicate or too-long entries are refused. |
| 2 | Automated tests cover the core logic and all pass | PASS | 51 of 51 passed here as well. |
| 3 | Data kept after closing and reopening | PASS (by test) | Wheels, choices, theme, ad-free flag and deleted wheels all survive a restart in the tests. A real phone restart was not run. |
| 4 | Works with no internet, except ads | PASS (by code review) | The app makes no network calls except ads and the Play purchase. Wheels, settings and the privacy screen are all local. Not run offline on a phone. |
| 5 | Screen tests open every screen without errors | PASS | Main screen, result sheet, add and edit choices, My wheels (create, switch, rename, delete), settings, privacy screen, and the largest-text small-phone run. |
| 6 | No crashes in Google Play's pre-launch report | NOT YET | Checked after upload to closed testing, as the checklist says. |

## Looks right

| # | Item | Result | Note |
| --- | --- | --- | --- |
| 7 | Matches the approved design, or differences listed | PASS, with differences | See "Differences from the approved design" below. |
| 8 | Readable in light and dark mode | PASS, with one minor item | Pasta slice and tag text is below the usual contrast target (item B). Everything else is 4.9:1 or better. |
| 9 | Small and large phone, main orientation | PASS (by test) | Small phone 360 x 640 dp and a large phone 411 x 731 dp were both checked. Landscape was not checked; the charter does not ask for it. |
| 10 | Text readable at the largest font size | PASS (by test) | Run at double text size on the small phone with no overflow errors. |
| 11 | Buttons and touch targets large enough | PASS (by code) | Choice tags and "+ Add" are at least 48 dp tall, the result buttons 52 dp, the wheel is one large target. |

## Ads and the ad-free option

| # | Item | Result | Note |
| --- | --- | --- | --- |
| 12 | Ads never cover main controls or the key action | PASS (by code) | The banner sits at the bottom edge under the main content. The result sheet sits above it. Needs a look on a real phone. |
| 13 | No ad the moment the app opens for the first time | PASS | The banner starts from the second launch on. Covered by a test. |
| 14 | Test ads only in test builds | PASS (by code) | Test ad codes in debug builds. Release builds need the real ad codes, and the release workflow refuses to build without them. |
| 15 | Buying the ad-free option removes ads straight away and survives reinstalling | PASS (by test) for the logic; NOT CHECKED on a phone | Tests confirm the banner goes at once after a purchase and that a restored purchase turns ads off. A real Play purchase needs a phone and a Play test purchase (Director step). |

## Store and privacy

| # | Item | Result | Note |
| --- | --- | --- | --- |
| 16 | No accounts, and no personal data beyond what the ad provider needs | PASS | No sign-in. Only the internet permission is requested. Ad consent is handled by Google's consent form. |
| 17 | Privacy policy link works, in the app and on the listing | PARTLY CHECKED | Inside the app, the link points to the published address for app-001. The policy text matches what the app does (ad consent, "Privacy choices for ads" shown only when required, data stays on the phone). This session could not reach the published address, so the live link is NOT CHECKED. The listing link comes at the store stage. |
| 18 | App name, icon and text use no other company's brand | PASS | "Fair Spin" has no trademark in it. No other brand appears in the app text. "Google" appears only as the ad and store provider in the policy, which is accurate. |
| 19 | Every library's licence allows commercial use | PASS | Flutter packages: BSD-style licence. Google's ads package: Apache 2.0. The other direct packages are Flutter Authors or Chromium packages under BSD-style licences. The indirect packages were not each re-read. |

## Charter rules

| Rule | Result | Note |
| --- | --- | --- |
| One bottom banner only | PASS | One banner position in the code. |
| No full-screen ads | PASS | Only banner ads are used. No full-screen formats are in the code. |
| No ad before a spin | NEEDS CONFIRMATION | The banner shows on the main screen from the second launch, before the first spin, exactly as in the approved picture. Read as "no full-screen or interrupting ad before a spin", this passes. The Coordinator should confirm this reading with the Director before the listing text is written. |
| No accounts | PASS | |
| No personal data | PASS | |
| No casino or gambling look or wording | PASS | Warm palette, no coins or gold, no prize, jackpot, bet or lucky wording in the app text. |
| No trademarks | PASS | |
| English only | PASS | |

## Problems found

**A. Black outline around the "New wheel" button (My wheels screen, light and dark). Medium for the store pictures, low for the app.**
- It is visible in store picture `3-my-wheels-light.png` and `3-my-wheels-dark.png`. It is not keyboard focus: the focus is on the screen, not the button, and the input mode is touch.
- Changing the button's focus and hover colours does not remove it.
- Replacing the floating button with a plain full-width "New wheel" button at the bottom of the screen removes it completely (tested here). The look stays close to the approved style.
- Source not found in the app code or the material_ui package. Builder to either make the swap or find the cause. This is a change to the look, so it goes to the Coordinator, not fixed here.
- Until it is fixed, picture 3 should not be used in the listing.

**B. Pasta slice and tag text contrast. Minor.**
- Light mode: cream text on the orange slice is 3.18:1. Dark mode: 3.85:1. The usual target for small text is 4.5:1. The tag text is 16 px bold.
- The wheel labels are larger, so they pass the lower target for large text.
- Fix: change the Pasta colour or switch its text to dark in `lib/wheel/palette.dart`. Builder. Not fixed here because it changes a colour.

**C. Privacy page not reached from this session. Not a fault.** Check the published address once from a phone or browser before the listing stage.

## Differences from the approved design (Option B, Warm Coral)

- Colours, wheel shape, pointer, "TAP" centre, tags, result sheet with "Spin again" and "Remove it", and dark mode all match the approved pictures.
- The approved picture shows the small banner placeholder at the bottom. The store pictures do not show it, because the tests never load ads. The listing pictures can stay this way.
- Build additions not in the pictures (already listed by the Builder): the My wheels screen, the tap-to-edit box for choices (the pictures show a delete cross), and the empty-wheel look.
- The result sheet covers the lower part of the tags while it is open, as the Builder noted. The approved picture shows the same.
- The first-launch pulse on the TAP button is not visible in still pictures, but is in the code.

## Store screenshots

Saved in `apps/app-001/store/screenshots/` (phone size 1080 x 1920, light and dark):
- `1-main-light.png`, `1-main-dark.png`
- `2-result-light.png`, `2-result-dark.png`
- `3-my-wheels-light.png`, `3-my-wheels-dark.png`

Picture 3 has the item A outline and should be re-made after the fix.

## Not checkable here (needs a phone or Play)

- Ads showing, sitting under the bottom edge, and the result sheet sitting above the banner.
- Real Play purchase, and that the ad-free state survives reinstalling.
- Real-phone feel of the spin animation and the first-launch pulse.
- Pre-launch report, after upload to closed testing.
- The live privacy page address.
- Landscape orientation.

## Coordinator follow-up (2026-12-02)

- **A. Black outline on "New wheel": fixed.** It was a test-picture effect only: the test tool draws shadows as hard black lines. The real app always showed a soft shadow. The screenshot test now draws real shadows; pictures re-made.
- **B. Pasta colour contrast: fixed.** The Pasta slice colour is now darker (light mode 4.8:1, dark mode 5.5:1 with white text). Analysis clean; 51 tests pass; screenshots re-made.
- **C. "No ad before a spin": settled.** The approved Gate 1 + 2 packet says no ad "placed between the user and the spin", and the approved design B shows the small banner on the main screen. A bottom banner that never blocks or delays a spin meets the rule. The store listing must word it that way: "no full-screen ads, no ad before a spin".
