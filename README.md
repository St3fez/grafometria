# HandwritingAnalysis (Android MVP)

Android-first Flutter app for educational handwriting insights.

## Current Product Setup
- Localized UI (`en`, `it`, `es`, `fr`, `de`) via Flutter `gen-l10n`.
- In-app language selector (AppBar) with saved preference and system-default option.
- Live camera only (`ImageSource.camera`).
- No gallery/file picker access.
- Temporary camera file cleanup after processing (best-effort).
- Result shown in a modern popup with tabs (`Summary`, `Details`, `Share`).
- Last analysis result is kept in memory until app process kill.
- Traffic-light indicators for metrics (`GREEN`, `ORANGE`, `RED`).
- Free and ad-free: the full report (all metrics, detailed reading,
  scientific references) is available to everyone. No ad SDK is included.
- Voluntary contribution:
  - after every 3 completed analyses a dialog asks for an optional `€1.29`
    contribution ("Not now" closes it);
  - a heart button in the AppBar opens the same dialog at any time;
  - a contribution unlocks nothing; it is a consumable Google Play product,
    so it can be given more than once;
  - the completed-scan counter is stored locally (`shared_preferences`).
- Sharing options:
  - WhatsApp, Telegram, TikTok, Instagram, Facebook, system share.
- In-app policy workflow:
  - consent required before first analysis;
  - privacy/disclaimer sheet with withdraw-consent action.

## Dependencies in Use
- `image_picker` for live capture.
- `google_mlkit_text_recognition` (on-device) to reject printed text.
- `in_app_purchase` (^3.3.1, Google Play Billing Library 8 via `in_app_purchase_android` 0.5) for the voluntary contribution.
- `google_fonts` for modern typography.
- `flutter_localizations` + `intl` (SDK-pinned) for i18n.

## Play Console product
- In-app product id: `support_contribution_129` (consumable, price `€1.29`).
- Create it in Play Console > Monetize > Products > In-app products and
  activate it. Until it exists, release builds simply skip the prompt.
- Debug builds always show the dialog so the UI can be checked; the payment
  works only for builds installed from a Play testing track.
- `--dart-define=FORCE_NO_MONETIZATION=true` hides the contribution flow.

## Run
```bash
flutter pub get
flutter run -d <android_device_id>
```

## Public URL for Play Console
Only the privacy policy page is intended as public URL for Play Console:
- [`docs/privacy-policy.html`](docs/privacy-policy.html)
- Live URL: `https://st3fez.github.io/grafometria/privacy-policy.html`

GitHub Pages root (`/`) redirects directly to privacy policy.

## Notes
- The analysis pipeline is deterministic V1 and runs locally on-device.
- Educational content only: not a medical or psychological diagnosis.
