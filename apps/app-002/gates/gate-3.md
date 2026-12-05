# Gate 3 — app-002 Even Grid: approve for closed testing

**Date sent:** 2026-12-05

## Changes after the Director's answer (2026-12-05)

Your answer was "approve with changes". Everything below this section was written before it; the lines that no longer matched are corrected.

- **In the app:** the stopwatch and the eye button are gone, and so are best times. The hint is gone. A Rules button (book icon in the top bar) opens a rules screen. Check now costs one short ad: the app asks first, marks the wrong tiles only after the whole ad has played, and says "Check needs an internet connection" if no ad loads. A finished puzzle is recognised for free.
- **In the listing:** the short and full descriptions, the Play Console answers and the privacy policy now say this. The Rules screen is mentioned. The ad information is honest: a banner, plus an optional short ad each time you use Check. The short description is unchanged. Data safety is unchanged (same banner and rewarded ads from the same provider). There are now 8 screenshots (4 screens, light and dark); the upload order is in the listing file.
- **Tests:** the Checker re-check passed: 88 automated tests passed, none failed, 1 skipped (the screenshot-making test, which is run on request). The old count of 95 no longer applies, because the tests of removed features were removed.
- **Pending from you:** the Codemagic "app-002: check" re-run on the changed app. It is not done yet, so the earlier green result does not cover the changes.
- **Still open:** real-phone check of the Check ad (with and without internet), banner position, large phone, and the 10 and 12 size tiles under a finger. One small flaw: the internet message also shows if you refuse ad consent.

## Summary

- **Ready:** Yes. Store text, privacy policy and all Play Console answers are drafted. One thing is left for you: the contact email (you type it into Play Console yourself).
- **Matches the approved design:** Yes (Calm Teal, option A, five sizes 4 to 12). Only wording differs: the reset box says "Start again" instead of "Start", and the check message reads "1 tile is wrong. It is marked in red." The dark mode is the Builder's version of the same look.
- **Tests:** After the changes, 88 automated tests passed (1 skipped); the Codemagic re-run is pending. The Checker found no serious problem. Not seen yet on a real phone: the Check ad (with and without internet), the banner position, and how the 10 and 12 size tiles feel under a finger. Google's pre-launch report during the closed test covers crashes.
- **Ads and money:** Free. One small banner at the bottom of the main screen, plus an optional short ad for each Check (1 ad = 1 Check). No purchases.
- **Listing:** "Even Grid: Binary Logic", category Games > Puzzle. This is the company's first game listing; you started this cycle as a logic and puzzle game, and the listing says teens and adults, never children.
- **Tester service:** Testers Community, $15 for 15 testers, 14 days (price from the budget file, 30 November). Alternatives: PrimeTestLab from $19.99 for 12 testers, onTest about $18 for 12 devices. Order only after you approve this packet.
- **Your answer:** approve, approve with changes, or send back

## What I need from you

1. The contact email to show on the Play page (public). Do not send it here; you type it into Play Console yourself.
2. Ok on the name "Even Grid: Binary Logic". I could not search Google Play from here, so type it into the Play Store search once. If another app is nearly identical, an alternative is "Even Grid: Binary Puzzle".
3. Optional, 10 minutes on your Android phone: install the test build from a new green "app-002: check" run in Codemagic (it shows test ads, not real ones) and play a few puzzles at each size. The Checker could not do these real-phone items: tap Check and watch the ad, with and without internet, see where the banner sits, try a large phone, and try 10 x 10 and 12 x 12 with your finger (those tiles are smaller than Google's usual touch guide; you approved the sizes at the Design Gate).

## Store listing

- **Title:** Even Grid: Binary Logic (23 of 30 characters)
- **Short description:** Binary logic puzzles, one solution each. Five sizes, unlimited, dark mode. (74 of 80)
- **Full description:** `apps/app-002/store/listing.md` (about 2,500 of 4,000 characters). Says plainly: the rules, five sizes, unlimited puzzles with no repeats, back, forward, reset with confirmation, the Rules screen, Check unlocked by watching one short ad, automatic solve detection without ads, no account, data stays on the phone, dark mode, contains ads (banner and optional Check ad), no purchases, for teens and adults.
- **Icon and pictures:** icon `apps/app-002/store/icon-512.png` and feature picture `apps/app-002/store/feature-graphic-1024x500.png` (new, simple; I made both from the approved icon artwork); 8 screenshots, light and dark, in `apps/app-002/store/screenshots/` (main, check, rules, settings). The screenshots do not show the ads, because the test run never loads them; the description tells people about them.
- **Price and ads:** Free with ads: one banner and an optional short ad for each Check. No purchases.

## Compliance

| Item | Answer | Notes |
| --- | --- | --- |
| Privacy policy | https://asp-studio.github.io/company-handbook/privacy/app-002.html | Reviewed: matches the app (banner and Check ads, no purchases, no accounts, data stays on the phone). The page only appears once app-002's work is merged into the main branch. That merge is not open yet; with your approval of this packet, the Coordinator opens it for you to merge. After merging, open the link once in a browser; it could not be reached from here. |
| Data safety | Collects and shares through the ad provider only: approximate location, device or advertising ID, ad interactions, crash and performance data. Nothing collected by ASP Studio. Puzzles, times and settings never leave the phone. | Full table in `apps/app-002/store/play-answers.md`. Compare with Google's current ad-provider guide when filling the form. |
| Contains ads | Yes | Banner and the optional Check ad (a "rewarded" ad) are both declared under Ads, and in the listing. |
| Target audience | 13 and over (13-15, 16-17, 18+) | Never children. A puzzle game must not look aimed at children: calm colours, plain shapes, no cartoons, and the wording says teens and adults. Not marked as child-directed anywhere. |
| Content rating | Expected: lowest age group (Everyone) | Category "Game". Digital purchases: No. Final result comes from Google's questionnaire. Answers drafted. |
| Purchases | None | So no Play merchant account is needed (the problem we had with app-001). |

Other checks done: no accounts (app access: "everything available without login"); only the internet permission; no gambling words, no trademarks or other games' names. Not completed here: Google's help pages could not be opened from this session, so the policy checklist is done from my knowledge of the rules. The production-access answers come at stage 10, when the test has real dates and feedback.

## After you approve

You'll get a step-by-step guide for Play Console, AdMob (a banner unit and a second, rewarded unit) and for ordering the testers. Uploading to closed testing completes this month's milestone.

Details: `apps/app-002/store/listing.md`, `apps/app-002/store/play-answers.md`, `apps/app-002/store/check-report.md`.
