# Gate 3 — app-001 Fair Spin: approve for closed testing

**Date sent:** 2026-12-02

## Summary

- **Ready:** Yes. Store text, privacy policy and all Play Console answers are drafted. Two things are left for you: the contact email and the price of "remove ads" (see "What I need from you").
- **Matches the approved design:** Yes (Warm Coral, option B). Added screens not in the pictures: My wheels list and a small edit box for choices.
- **Tests:** All 51 automated and screen tests passed, and your Codemagic check came back green. Not seen yet on a real phone: ads, the real purchase, and the feel of the spin. Google's pre-launch report during the closed test will cover those.
- **Try it yourself (optional, 5 minutes):** Open your last green "app-001: check" run in Codemagic and download the Android file from its results. It shows test ads, not real ones.
- **Tester service:** Testers Community, $15 for 15 testers, 14 days. Their site says money back if Google refuses production access (the wording differs between their pages, so read their refund terms before paying). Alternatives: PrimeTestLab from $19.99 for 12 testers, onTest about $18 for 12 devices. Prices from 30 November; A search on 2 December still showed Testers Community at $15; the other two were not re-checked. Order only after you approve this packet.
- **Your answer:** approve, approve with changes, or send back

## What I need from you

1. The contact email to show on the Play page (public). Do not send it here; you type it into Play Console yourself.
2. The price for "remove ads". My suggestion: $2.99, one time.
3. Ok on the name "Fair Spin: Wheel Picker". Another developer has "Spin the Wheel - Fair Picker", which is close but not the same. I judge it fine. If you want more distance, an alternative is "Fair Spin: Decision Wheel".

## Store listing

- **Title:** Fair Spin: Wheel Picker (23 of 30 characters)
- **Short description:** Spin a wheel to decide. No full-screen ads, dark mode, all wheels free. (71 of 80)
- **Full description:** `apps/app-001/store/listing.md` (about 2,200 of 4,000 characters). Says plainly: contains ads, one small banner on the main screen, no full-screen ads, no ad before or between spins, every wheel free, wheels saved on the phone, dark mode, one-time purchase to remove the banner.
- **Icon and screenshots:** icon `apps/app-001/store/icon-512.png`; feature picture `apps/app-001/store/feature-graphic-1024x500.png` (new, simple; I made it from the icon artwork); screenshots light and dark in `apps/app-001/store/screenshots/` (main, result, my wheels).
- **Price and ads:** Free with ads, plus a one-time purchase to remove them. Price: your decision (suggested $2.99).

## Compliance

| Item | Answer | Notes |
| --- | --- | --- |
| Privacy policy | https://asp-studio.github.io/company-handbook/privacy/app-001.html | I updated the text to match exactly what the ad provider collects. The page only appears once the open pull request is merged into the main branch (the website is built from main). After merging, open the link once in a browser; it could not be reached from here. |
| Data safety | Collects and shares through the ad provider only: approximate location, device or advertising ID, ad interactions, crash and performance data. Nothing collected by ASP Studio. Wheels never leave the phone. | Full table in `apps/app-001/store/play-answers.md`. Compare with Google's current ad-provider guide when filling the form. |
| Contains ads | Yes | Declared in Play Console and in the listing. |
| Target audience | 13 and over (13-15, 16-17, 18+) | Never children. Not marked as child-directed anywhere. |
| Content rating | Expected: lowest age group (Everyone) | Final result comes from Google's questionnaire. Answers drafted. |

Other checks done: no accounts (app access: "everything available without login"); only the internet permission; purchase uses Google Play billing; no gambling words, no trademarks. Not completed here: Google's help pages could not be opened from this session, so the policy checklist is done from my knowledge of the rules. The production-access answers are a draft with blanks for the real test results, finished at stage 10.

## After you approve

You'll get a step-by-step guide for Play Console and for ordering the testers. Uploading to closed testing completes this month's milestone.

Details: `apps/app-001/store/listing.md`, `apps/app-001/store/play-answers.md`, `apps/app-001/store/production-access-answers.md`.
