# Fonts — Google Sans

The Poppa design system uses **Google Sans** for every text style. Google Sans
is a proprietary Google typeface (not available on Google Fonts / pub.dev), so
the files are not committed here.

## To enable pixel-perfect text

Drop the font files into this folder with **exactly** these names:

| File | Weight |
|------|--------|
| `GoogleSans-Regular.ttf` | 400 |
| `GoogleSans-Medium.ttf`  | 500 |
| `GoogleSans-Bold.ttf`    | 700 |

Then **uncomment** the `fonts:` block in `../pubspec.yaml` (already prepared)
and run `flutter pub get`.

The token text styles in `lib/src/tokens/typography.dart` already reference
family `"Google Sans"`, so text starts rendering accurately the moment the
files are present. Until then, Flutter falls back to the platform default font.
