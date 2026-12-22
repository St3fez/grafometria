# Play Store Publication Checklist (HandwritingAnalysis)

Last review date: December 22, 2026

## 1) Mandatory public links
- Privacy Policy URL:
  - `https://st3fez.github.io/grafometria/privacy-policy.html`
- No other public legal pages are required for current release.

## 2) Store listing alignment
- App name shown: `HandwritingAnalysis`.
- Short/full description must state:
  - educational and non-diagnostic purpose;
  - camera live only;
  - no gallery import.
- State that the app is free, has no ads, and offers an optional voluntary
  contribution that unlocks nothing.

## 3) Data Safety form (verify before submit)
Because SDK behavior and Play questions can evolve, re-check at submission time.

Suggested declarations to verify:
- Data collected by app/SDKs:
  - Purchase history (Google Play Billing, only if the user contributes).
- Data shared:
  - None for advertising: no ad SDK and no advertising ID
    (`AD_ID` permission is explicitly removed in the manifest).
- Data processing purposes:
  - App functionality.
  - Fraud prevention and billing integrity (store-side).
- Security:
  - Data in transit encrypted (per provider/platform standards).

## 4) Ads declaration
- Mark the app as **not** containing ads (App content > Ads).
- App content > Advertising ID: declare that the app does not use it.

## 5) In-app products
- Product ID in code: `support_contribution_129` (consumable, €1.29).
- Create it in Play Console with a localized title/description such as
  "Voluntary contribution" and make clear it unlocks no content.
- The old `pro_report_099` product is no longer used: deactivate it.
- Confirm test accounts for billing flows.

## 6) Internal/Open testing
- Configure Play license testers so contributions can be tested without
  real charges.
- Validate:
  - The contribution dialog appears after the 3rd, 6th, 9th analysis.
  - "Not now" closes it; the heart button in the AppBar opens it anytime.
  - A test contribution shows the thank-you message.
  - Summary and Details tabs show everything without any payment.

## 7) Compliance wording checks
- Keep in-app and public docs consistent:
  - no diagnosis claim;
  - no guaranteed disease detection;
  - red/orange/green are screening-style markers.
- Keep contact information updated in Play developer profile.

## 8) Release artifacts
- Upload signed AAB built from release config.
- Verify package name consistency: `com.grafometria.grafometria`.
- Check version code and version name increments.
