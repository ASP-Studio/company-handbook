# app-002 Even Grid: draft answers for the production-access application

STATUS: early draft, written 15 December 2026 during the closed test. Every line marked [FILL] depends on what really happens during the test and must be completed from the real dates, Play Console figures and tester feedback. Do not paste anything with a [FILL] left in it, and never claim something that did not happen.

Google asks these questions on the "Apply for production" form (wording may differ; it covers closed-test engagement, the app, and production readiness). Rule: at least 12 testers opted in for 14 days in a row (check the exact current figure on the Play Console Dashboard before applying).

## About your closed test

**1. How did you recruit your testers?**
I used a paid tester community service (Testers Community) that supplies real people with Android phones who join the closed test through its Google Group and use the app. [FILL: number of testers who stayed opted in for the whole 14 days, and any replacements the service made.] I did not use fake or automated accounts.

**2. How easy was it to recruit testers?**
Ordering was easy. At first the testers could not reach the app because I had set up an email list instead of the service's Google Group; after I added the group on 8 December 2026 the service's re-check passed. [FILL: anything else that happened.]

**3. Test dates**
Closed test track live since 7 December 2026. 12 or more testers opted in from [FILL: date from the Dashboard]. 14 days completed on [FILL]. Testers opted in continuously: [FILL].

**4. Describe how testers engaged with your app, and summarise their feedback.**
[FILL: the tester service's written report, and any engagement figures Play Console shows. Only what really came in.]

**5. What changes did you make because of the testing?**
Testers reported that version 1.0.0 crashed on start. Play Console showed the cause (a part of the ad library was removed by the release build's code optimiser). Version 1.0.1, uploaded to closed testing on 10 December 2026, fixes it. [FILL: confirm from Android vitals that 1.0.1 has no launch crashes, and add any change made because of the tester report.]

## About your app

**6. Who is the intended audience, and what is the app for?**
Teens and adults (13 and over) who enjoy a quiet logic puzzle. It is a binary grid puzzle: fill the grid with circles and diamonds so that every rule is met. It has no accounts and is not designed for children.

**7. How does the app provide value to users?**
Unlimited puzzles at five grid sizes, each with exactly one solution, made on the phone and playable offline. Undo, redo, a reset that asks first, a rules screen, and light and dark mode. The app does not repeat a puzzle at a size until all puzzles of that size are solved. One small banner ad at the bottom of the main screen, plus an optional short ad the player chooses to watch to use Check (marks wrong tiles). No purchases, no timer.

**8. What is your expected number of installs in the first year?**
[Director decides. A modest figure is honest, e.g. a few thousand.]

## Production readiness

**9. Did you fix all problems found in the pre-launch report and tester feedback?**
[FILL: the launch crash in 1.0.0 (Android vitals, "androidx.startup.StartupException", WorkManager database) was fixed in 1.0.1 by turning off release code shrinking. Say whether Android vitals shows any crash for 1.0.1. If Play Console shows no pre-launch report (as happened for app-001), say so honestly and cite Android vitals instead.]

**10. Policy compliance**
- Privacy policy published and linked.
- Data safety form matches the ad library's data use and the privacy policy.
- Ads declared, including the optional rewarded ad for Check. Target audience 13+. Content rating questionnaire completed.
- No in-app purchases.
