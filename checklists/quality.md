# Quality checklist

The Checker marks each line pass or fail before Gate 3.

## Works correctly

- [ ] The core function gives correct results for normal, edge and wrong inputs
- [ ] Automated tests cover the core logic, and all pass
- [ ] Data the user enters is kept after closing and reopening the app
- [ ] Works with no internet connection, except for ads
- [ ] The screen tests open every screen of the app without errors
- [ ] No crashes in Google Play's pre-launch report (checked after the upload to closed testing, before production access)

## Looks right

- [ ] Matches the approved design, or the differences are listed
- [ ] Readable in light and dark mode
- [ ] Works on a small phone and a large phone, in the main orientation
- [ ] Text stays readable with the phone's largest font size
- [ ] Buttons and touch targets are large enough to tap easily

## Ads and the ad-free option

- [ ] Ads never cover the app's main controls or appear during the key action
- [ ] No ad appears the moment the app opens for the first time
- [ ] Test ads only in test builds
- [ ] Buying the ad-free option removes ads straight away, and survives reinstalling

## Store and privacy

- [ ] No user accounts, and no personal data collected beyond what the ad provider needs
- [ ] Privacy policy link works, both inside the app and on the listing
- [ ] App name, icon and text use no other company's brand
- [ ] Every library's licence allows commercial use
