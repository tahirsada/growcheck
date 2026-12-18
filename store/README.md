# Store listing assets (Google Play and App Store)

The Play Store text (title, descriptions, release notes in English and Urdu), the App content answers and the release steps are in [`PLAY_STORE_LISTING.md`](PLAY_STORE_LISTING.md). The privacy policy is [`../PRIVACY.md`](../PRIVACY.md).

## Google Play

| File | Where it goes in Play Console | Size |
|---|---|---|
| `icon-512.png` | Main store listing → App icon | 512 × 512 |
| `feature-graphic-1024x500.png` | Main store listing → Feature graphic | 1024 × 500 |
| `screenshots/en/*.png` | Main store listing (English) → Phone screenshots | 1080 × 1920 |
| `screenshots/ur/*.png` | Urdu translation of the listing → Phone screenshots | 1080 × 1920 |

Upload the screenshots in file-name order (1 to 6). Play needs at least 2 phone screenshots and allows up to 8.

## Apple App Store

| Folder | Where it goes in App Store Connect | Size |
|---|---|---|
| `app-store/iphone-6.9/en`, `/ur` | iPhone → 6.9" Display | 1320 × 2868 |
| `app-store/ipad-13/en`, `/ur` | iPad → 13" Display (required: the app supports iPad) | 2064 × 2752 |

App Store Connect scales these down for smaller iPhones and iPads. It takes the app icon from the build, and it has no feature graphic. Put the Urdu set in the Urdu localization of the listing.

## Regenerating

The screenshots are built from the app's golden screenshots, so refresh those first, then render:

```bash
cd app
flutter test --update-goldens screenshot_test/
flutter test --update-goldens screenshot_test/ --dart-define=SHOT_DEVICE=tablet   # iPad screens
cd ..
node store/tool/render.js
```

Captions and layout are in `store/tool/render.js`. The Urdu captions should be checked by a native speaker.
