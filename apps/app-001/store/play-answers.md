# app-001 Fair Spin: draft answers for Play Console forms

Draft for the Director to copy. Prepared 2 December 2026 from the app's source, the privacy policy at `docs/privacy/app-001.md` and the Checker's results. Google's forms change often and this session could not open Google's help pages, so read each question as it appears and tell the session if the wording differs.

Facts the answers rest on: no accounts, no sign-in; wheels and choices stay on the phone; only permission is internet (for ads and the Play purchase); one small banner ad (Google AdMob) on the main screen; no full-screen ads; one in-app purchase "remove_ads" through Google Play billing; six libraries, all from Google or the Flutter team, none that collect data apart from the ad library and the Play billing library.

## 1. Privacy policy

URL: https://asp-studio.github.io/company-handbook/privacy/app-001.html
Open it in a browser once before pasting. This session could not reach it.

## 2. App access

- "All functionality is available without special access" (no login, no restricted areas).

## 3. Ads declaration

- Does your app contain ads? **Yes.**
- (Listing also says so: "This app contains ads".)

## 4. Target audience and content

- Target age groups: **13-15, 16-17 and 18 and over.** Do not tick anything younger. (A more cautious choice is 16-17 and 18+ only; the app is the same either way.)
- Could the app appeal to children (under 13)? **No.** The look is warm and plain, with no cartoon characters, games or rewards. The listing says "for adults and teens".
- Store listing wording must not say or hint "kids" or "family".
- Because the app is not for children, the Families policy does not apply.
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
| Is all user data encrypted in transit? | **Yes** (ad and billing libraries use HTTPS) |
| Do you provide a way for users to request deletion of their data? | **No.** ASP Studio collects nothing and holds no data to delete. The wheels are deleted by uninstalling or deleting them in the app. (The ad data is held by Google; the privacy policy points to Google's controls.) |
| Account creation | **Not applicable.** The app has no accounts. |
| Independent security review | No |

### Data types

Tick only these. Everything else: No.

| Data type | Collected | Shared | Optional? | Purposes | Why |
| --- | --- | --- | --- | --- | --- |
| Location: **Approximate location** | Yes | Yes (with Google AdMob) | No, but ad consent can limit it | Advertising or marketing | The ad library derives approximate location from the IP address |
| App info and performance: **Crash logs** and **Diagnostics** | Yes | Yes (with Google AdMob) | No | Analytics (the form has no "diagnostics" purpose for ad libraries; choose Analytics) and Fraud prevention, security and compliance | Ad library technical data |
| Device or other IDs: **Device or other IDs** | Yes | Yes (with Google AdMob) | No, but ad consent can limit it | Advertising or marketing, Fraud prevention, security and compliance | Advertising ID |
| App activity: **App interactions** | Yes | Yes (with Google AdMob) | No | Advertising or marketing | Ad views and taps |

Not collected: name, email, address, phone, user IDs, photos, files, contacts, calendar, messages, audio, health, fitness, financial info, web browsing, precise location, purchase history held by ASP Studio. The wheels and choices a person types are kept on the phone only, never sent off it, so they do not count as collected.

Payment: the purchase is handled by Google Play billing. Google Play's own billing does not need to be declared as ASP Studio collecting payment data.

Before submitting, compare this table with Google's current AdMob guide for the Data safety form (search "AdMob Play data disclosure"). Google updates the list with new ad library versions. If the guide lists extra items, tick those too. Over-declaring is safe; under-declaring is not.

## 7. Content rating questionnaire (IARC)

- Email: the Director's contact email (never written in the repository).
- Category: **Utility, Productivity, Communication, or Other.** (Not a game, not social.)

| Question | Answer |
| --- | --- |
| Violence | No |
| Blood or gore | No |
| Sexual content or nudity | No |
| Profanity or crude humour | No |
| Controlled substances (drugs, alcohol, tobacco) | No |
| Fear or horror | No |
| Gambling or simulated gambling | **No.** A decision picker; no money, no stakes, no casino look |
| Users can interact or share content with other users | No |
| Shares the user's location with other users | No |
| User-generated content visible to others | No. What people type stays on their phone |
| Unrestricted web access or links to browse the web | No (the only link is the privacy policy and Google's ad consent form) |
| Digital purchases | **No** (changed 2026-12-02: the Director chose ads only for now; no purchase in the app) |
| Ads | The questionnaire does not rate ads. Ads are declared separately above |

Expected result: lowest age group, such as Everyone / PEGI 3 / USK 0 / ESRB Everyone. This is the expected result, not a promise. Whatever the questionnaire returns is what applies.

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

## 10. In-app product

- Product id: `remove_ads` (must be exactly this; the app asks for it by name).
- Type: one-time product (not a subscription).
- Name: "Remove ads". Description: "Remove the small banner ad. Pay once; no subscription."
- Price: Director decides (suggestion $2.99). Play shows the price before purchase.
- Must be set to Active in Play Console before the app can offer the purchase.
