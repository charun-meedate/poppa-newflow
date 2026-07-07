import 'package:flutter/widgets.dart';

/// Typography scale — mirrors the Figma "Typography" page 1:1 (38 styles).
///
/// Source: [PP] Design System · page "Typography".
/// Every style uses the **Google Sans** family. `height` is expressed as
/// `lineHeightPx / fontSizePx` so it stays exact to the Figma spec.
/// Letter-spacing is 0 across the entire system.
///
/// NOTE: "Google Sans" is a proprietary Google typeface and is NOT bundled by
/// default. Drop the .ttf files into `packages/poppa_ui/fonts/` and declare the
/// family in pubspec.yaml for true pixel-perfect rendering; until then Flutter
/// falls back to the platform default.
abstract final class PoppaTypography {
  const PoppaTypography._();

  /// The one family used everywhere in the system.
  ///
  /// Package-prefixed so consumers (the app, widgetbook) resolve the font that
  /// poppa_ui bundles — without re-declaring it. Flutter exposes a font declared
  /// in package `poppa_ui` as `packages/poppa_ui/<family>`.
  static const String fontFamily = 'packages/poppa_ui/Google Sans';

  // Figma weight names → Flutter weights (no Semibold/600 exists in this file).
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight bold = FontWeight.w700;

  // ---------------- Display ----------------
  static const TextStyle displayXl =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 60, fontWeight: bold, height: 78 / 60);
  static const TextStyle displayLg =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 50, fontWeight: bold, height: 66 / 50);
  static const TextStyle displayMd =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 42, fontWeight: bold, height: 54 / 42);
  static const TextStyle displaySm =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 34, fontWeight: bold, height: 44 / 34);

  // ---------------- Heading ----------------
  static const TextStyle headingH1 =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 30, fontWeight: bold, height: 40 / 30);
  static const TextStyle headingH2 =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 24, fontWeight: bold, height: 32 / 24);
  static const TextStyle headingH3 =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 20, fontWeight: bold, height: 26 / 20);
  static const TextStyle headingH4 =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 16, fontWeight: bold, height: 22 / 16);
  static const TextStyle headingH5 =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 14, fontWeight: bold, height: 20 / 14);
  static const TextStyle headingH6 =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 12, fontWeight: bold, height: 16 / 12);

  // ---------------- Body · lg (16) ----------------
  static const TextStyle bodyLgRegular =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 16, fontWeight: regular, height: 22 / 16);
  static const TextStyle bodyLgMedium =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 16, fontWeight: medium, height: 22 / 16);
  static const TextStyle bodyLgBold =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 16, fontWeight: bold, height: 22 / 16);

  // ---------------- Body · md (14) ----------------
  static const TextStyle bodyMdRegular =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 14, fontWeight: regular, height: 20 / 14);
  static const TextStyle bodyMdMedium =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 14, fontWeight: medium, height: 20 / 14);
  static const TextStyle bodyMdBold =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 14, fontWeight: bold, height: 20 / 14);

  // ---------------- Body · sm (12) ----------------
  static const TextStyle bodySmRegular =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 12, fontWeight: regular, height: 16 / 12);
  static const TextStyle bodySmMedium =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 12, fontWeight: medium, height: 16 / 12);
  static const TextStyle bodySmBold =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 12, fontWeight: bold, height: 16 / 12);

  // ---------------- Body · xs (10) ----------------
  static const TextStyle bodyXsRegular =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 10, fontWeight: regular, height: 14 / 10);
  static const TextStyle bodyXsMedium =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 10, fontWeight: medium, height: 14 / 10);
  static const TextStyle bodyXsBold =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 10, fontWeight: bold, height: 14 / 10);

  // ---------------- Link ----------------
  static const TextStyle linkLg =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 16, fontWeight: regular, height: 22 / 16, decoration: TextDecoration.underline);
  static const TextStyle linkMd =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 14, fontWeight: regular, height: 20 / 14, decoration: TextDecoration.underline);
  static const TextStyle linkSm =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 12, fontWeight: regular, height: 16 / 12, decoration: TextDecoration.underline);
  static const TextStyle linkXs =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 10, fontWeight: regular, height: 14 / 10, decoration: TextDecoration.underline);

  // ---------------- Label ----------------
  static const TextStyle labelMdMedium =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 14, fontWeight: medium, height: 20 / 14);
  static const TextStyle labelMdRegular =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 14, fontWeight: regular, height: 20 / 14);
  static const TextStyle labelSmMedium =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 12, fontWeight: medium, height: 16 / 12);
  static const TextStyle labelSmRegular =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 12, fontWeight: regular, height: 16 / 12);

  // ---------------- Button ----------------
  static const TextStyle buttonLg =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 16, fontWeight: medium, height: 22 / 16);
  static const TextStyle buttonMd =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 14, fontWeight: medium, height: 20 / 14);
  static const TextStyle buttonSm =
      TextStyle(fontFamily: fontFamily, letterSpacing: 0, leadingDistribution: TextLeadingDistribution.even, fontSize: 12, fontWeight: medium, height: 16 / 12);

  /// All 38 styles keyed by their Figma name — drives the catalog page.
  static const Map<String, TextStyle> all = <String, TextStyle>{
    'Display/xl': displayXl,
    'Display/lg': displayLg,
    'Display/md': displayMd,
    'Display/sm': displaySm,
    'Heading/h1': headingH1,
    'Heading/h2': headingH2,
    'Heading/h3': headingH3,
    'Heading/h4': headingH4,
    'Heading/h5': headingH5,
    'Heading/h6': headingH6,
    'Body/lg/regular': bodyLgRegular,
    'Body/lg/medium': bodyLgMedium,
    'Body/lg/bold': bodyLgBold,
    'Body/md/regular': bodyMdRegular,
    'Body/md/medium': bodyMdMedium,
    'Body/md/bold': bodyMdBold,
    'Body/sm/regular': bodySmRegular,
    'Body/sm/medium': bodySmMedium,
    'Body/sm/bold': bodySmBold,
    'Body/xs/regular': bodyXsRegular,
    'Body/xs/medium': bodyXsMedium,
    'Body/xs/bold': bodyXsBold,
    'Link/lg': linkLg,
    'Link/md': linkMd,
    'Link/sm': linkSm,
    'Link/xs': linkXs,
    'Label/md/medium': labelMdMedium,
    'Label/md/regular': labelMdRegular,
    'Label/sm/medium': labelSmMedium,
    'Label/sm/regular': labelSmRegular,
    'Button/lg': buttonLg,
    'Button/md': buttonMd,
    'Button/sm': buttonSm,
  };
}
