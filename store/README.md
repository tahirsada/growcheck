# Google Play store listing assets

| File | Where it goes in Play Console | Size |
|---|---|---|
| `icon-512.png` | Main store listing → App icon | 512 × 512 |
| `feature-graphic-1024x500.png` | Main store listing → Feature graphic | 1024 × 500 |
| `screenshots/en/*.png` | Main store listing (English) → Phone screenshots | 1080 × 1920 |
| `screenshots/ur/*.png` | Urdu translation of the listing → Phone screenshots | 1080 × 1920 |

Upload the screenshots in file-name order (1 to 6). Play needs at least 2 phone screenshots and allows up to 8.

## Regenerating

The screenshots are built from the app's golden screenshots, so refresh those first, then render:

```bash
cd app && flutter test --update-goldens screenshot_test/ && cd ..
node store/tool/render.js
```

Captions and layout are in `store/tool/render.js`. The Urdu captions should be checked by a native speaker.
