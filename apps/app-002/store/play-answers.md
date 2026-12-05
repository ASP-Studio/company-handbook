# app-002 Even Grid: draft answers for Play Console forms

Draft for the Director to copy. Prepared 5 December 2026 from the app's source, the privacy policy at `docs/privacy/app-002.md`, the Checker's report and app-001's answers. Google's help pages could not be opened in this session, so read each question as it appears and tell the session if the wording differs.

Facts the answers rest on: no accounts, no sign-in; puzzle in progress, a list of played-puzzle fingerprints and settings stay on the phone; only permission is internet (for ads); one small banner ad and one optional rewarded ad (watch one short ad to unlock one Check), both Google AdMob, with consent handling; no purchases of any kind (the remove-ads option is switched off, no billing is used); same six libraries as the template, none that collect data apart from the ad library.

Lessons from app-001 applied: no merchant account is needed because there is no in-app product; "digital purchases" is No; the rewarded ad is declared under Ads.

## 1. Privacy policy

URL: https://asp-studio.github.io/company-handbook/privacy/app-002.html
Live only after the pull request is merged to main. Open it in a browser once before pasting.

## 2. App access

- "All functionality is available without special access" (no login, no restricted areas). The Check ad is optional and needs no account; solving is detected without an ad.

## 3. Ads declaration

- Does your app contain ads? **Yes.**
- The listing says so: "This app contains ads" with the banner and the optional short ad for each Check described.
- Ad types in the app: one banner at the bottom of the main screen, and a rewarded ad that the player chooses to watch after tapping Check and confirming (the Check button carries a small "Ad" badge). The tiles are marked only after the whole ad has played. No interstitial or full-screen ads appear on their own. Without an internet connection no ad loads and Check does not run.

## 4. Target audience and content

- Target age groups: **13-15, 16-17 and 18 and over.** Do not tick anything younger. (A more cautious choice is 16-17 and 18+ only; the app is the same either way.)
- Could the app appeal to children (under 13)? **No.** The look is calm and plain: teal, sand and simple shapes, no cartoon characters, mascots, rewards, coins or animations aimed at children. It is a puzzle game, so the listing wording matters: it says "for teens and adults" and never "kids" or "family".
- Because the app is not for children, the Families policy does not apply. Ads shown are not child-directed.
- In AdMob (Director step later): do not mark the app as child-directed; do not mark users as under the age of consent.

## 5. Advertising ID declaration

- Does your app use an advertising ID? **Yes.** (The ad library uses it.)
- Purpose: **Advertising or marketing.**
- Only the Ads library uses it; no analytics purpose.

## 6. Data safety

### Overview questions

| Question | Answer |
| --- | --- |
| Does the app collect or share any of the required user data types? | **Yes** (only through the ad library; see below) |
| Is all user data encrypted in transit? | **Yes** (the ad library uses HTTPS) |
| Do you provide a way for users to request deletion of their data? | **No.** ASP Studio collects nothing and holds no data to delete. Game data is deleted by uninstalling the app. (The ad data is held by Google; the privacy policy points to Google's controls.) |
| Account creation | **Not applicable.** The app has no accounts. |
| Independent security review | No |

### Data types

Tick only these. Everything else: No.

| Data type | Collected | Shared | Optional? | Purposes | Why |
| --- | --- | --- | --- | --- | --- |
| Location: **Approximate location** | Yes | Yes (with Google AdMob) | No, but ad consent can limit it | Advertising or marketing | The ad library derives approximate location from the IP address |
| App info and performance: **Crash logs** and **Diagnostics** | Yes | Yes (with Google AdMob) | No | Analytics and Fraud prevention, security and compliance | Ad library technical data |
| Device or other IDs: **Device or other IDs** | Yes | Yes (with Google AdMob) | No, but ad consent can limit it | Advertising or marketing, Fraud prevention, security and compliance | Advertising ID |
| App activity: **App interactions** | Yes | Yes (with Google AdMob) | No | Advertising or marketing | Ad views, taps and rewarded-ad completion |

Not collected: name, email, address, phone, user IDs, photos, files, contacts, calendar, messages, audio, health, fitness, financial info, purchase history, web browsing, precise location. The puzzle in progress, the played-puzzle list and settings stay on the phone and are never sent off it, so they do not count as collected.

Before submitting, compare this table with Google's current AdMob guide for the Data safety form (search "AdMob Play data disclosure"). Over-declaring is safe; under-declaring is not. Confirmed after the Gate 3 changes: the app still has the same banner and one rewarded ad from the same ad library (the rewarded ad now unlocks Check instead of a hint), no new permission and no new library, so the Data safety table stays exactly as it is.

## 7. Content rating questionnaire (IARC)

- Email: the Director's contact email (never written in the repository).
- Category: **Game** (this is the first game listing; app-001 chose Utility).

| Question | Answer |
| --- | --- |
| Violence | No |
| Blood or gore | No |
| Sexual content or nudity | No |
| Profanity or crude humour | No |
| Controlled substances (drugs, alcohol, tobacco) | No |
| Fear or horror | No |
| Gambling or simulated gambling | **No.** A logic puzzle; no money, no chance, no casino look |
| Users can interact or share content with other users | No |
| Shares the user's location with other users | No |
| User-generated content visible to others | No |
| Unrestricted web access or links to browse the web | No (the only links are the privacy policy and Google's ad consent form) |
| Digital purchases | **No.** The app has no purchases. |
| Ads | The questionnaire does not rate ads. Ads, including the rewarded ad, are declared separately above |

Expected result: lowest age group, such as Everyone / PEGI 3 / USK 0 / ESRB Everyone. This is the expected result, not a promise. Whatever the questionnaire returns is what applies. If the result is Everyone, the target audience stays 13+ anyway; choosing 13+ is about who the app is for, not the rating.

## 8. Other App content forms (all short)

| Form | Answer |
| --- | --- |
| Government app | No |
| Financial features | No |
| Health features | No |
| News app | No |
| Social features / user-to-user | No |
| COVID-19 contact tracing or status | No |
| Data deletion for accounts | Not applicable (no accounts) |

## 9. App signing and release

- Use Google Play App Signing (default, accept it). Upload an app bundle (Codemagic produces it at the release stage).
- Permissions: only INTERNET (plus the advertising ID permission added by the ad library). Nothing else is requested.
- Payments: none. No merchant account needed; no in-app product to create.
- AdMob (release stage): a banner unit and a second, rewarded unit are needed. Real ids are still empty; test ids only until then.
