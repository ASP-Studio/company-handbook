# app-001 Fair Spin: draft answers for the production-access application

STATUS: draft, updated 2026-12-17 with the launch crash and its fix (1.0.2). Started at stage 8 before the closed test. Every line marked [FILL] depends on what really happens during the test and must be completed at stage 10 from the real dates and tester feedback. Do not paste anything with a [FILL] left in it, and never claim something that did not happen.

Google asks these questions on the "Apply for production" form (wording may differ; it covers closed-test engagement, the app, and production readiness). Rules this answers: at least 12 testers opted in for 14 days in a row (check the exact current figure in Play Console before applying).

## About your closed test

**1. How did you recruit your testers?**
I used a paid tester community service (Testers Community) that supplies real people with Android phones who install the app from the closed test link and use it. [FILL from the Dashboard on the day of applying: number of testers opted in for 14 days in a row (12 were opted in for 10 days on 2026-12-14), and any replacements the service made.] I did not use fake or automated accounts.

**2. How easy was it to recruit testers?**
[FILL: honest answer, e.g. the service delivered the testers within N days of ordering.]

**3. Test dates**
Closed test started [FILL: date the 12th tester opted in; about 2026-12-04, since the Dashboard showed 10 days on 2026-12-14]. 14 days completed on [FILL: about 2026-12-18]. Testers opted in continuously: [FILL yes, and any who left].

**4. Describe how testers engaged with your app, and summarise their feedback.**
The tester service sent a written feedback report after the test. Its findings: no crashes or bugs were found on the devices they tested, and all features worked as intended. They made four suggestions: (1) a fuller store description with more search keywords, (2) a "Rate this app" option in Settings, (3) a confirmation pop-up when Back is pressed on the main screen, and (4) a "Share this app" option in Settings. They also made some general remarks (livelier spin visuals, checking dark mode readability, a help section, tips for creative uses). Their report said no crashes, but Play Console's Android vitals showed a crash at app launch on some devices (see answer 9), so I checked Google's own crash data and did not rely on the report alone. [FILL: add real tester counts and any other engagement details only if the service or Play Console shows them.]

**5. What changes did you make because of the testing?**
Version 1.0.1 adds a "Rate this app" option and a "Share this app" option in Settings, and the store description was rewritten to be fuller and easier to find in search. These changes answer the tester feedback. I did not add the exit confirmation pop-up: Android design guidance advises against asking for confirmation when the user presses Back, so the app still closes straight away. Version 1.0.1 was uploaded to closed testing on 13 December 2026. Version 1.0.2, uploaded on 15 December 2026, fixes a crash at app launch found in Android vitals (see answer 9).

## About your app

**6. Who is the intended audience, and what is the app for?**
Adults and teens (13 and over) who want a quick, random way to make everyday choices (where to eat, what to watch, whose turn it is). It is a simple utility with no accounts, and it is not designed for children.

**7. How does the app provide value to users?**
Users add choices, tap the wheel and get one result with an equal chance for each choice. Wheels are saved on the phone and are free. The app has no full-screen ads and no ad before a spin; it shows one small banner at the bottom of the main screen. There are no in-app purchases.

**8. What is your expected number of installs in the first year?**
[Director decides. A modest figure is honest, e.g. a few thousand.]

## Production readiness

**9. Did you fix all problems found in the pre-launch report and tester feedback?**
Yes. Android vitals in Play Console showed one crash: the app could close straight away at launch on some devices in versions before 1.0.2. Its cause was a build setting that shrinks the release version of the app and removed a part that the ad library needs when the app starts. I fixed the build settings so that part is kept, and released version 1.0.2 to closed testing on 15 December 2026. [FILL: after 2-3 days on 1.0.2, confirm from Android vitals that the crash no longer appears for 1.0.2, and that the app opens on my own phone.] [FILL: any other crashes or warnings in the pre-launch report, and what was done, or "none".]

**10. Policy compliance**
- Privacy policy published and linked.
- Data safety form matches the ad library's data use and the privacy policy.
- Ads declared. Target audience 13+. Content rating questionnaire completed.
- No in-app purchases (ads only, Director decision 2026-12-02).
