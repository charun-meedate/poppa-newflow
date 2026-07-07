/// Spacing scale — mirrors the Figma "Spacing" page 1:1.
///
/// Figma token name: `spacing/{value}`. Values are in logical pixels.
/// Source: [PP] Design System · page "Spacing".
abstract final class PoppaSpacing {
  const PoppaSpacing._();

  static const double s0 = 0;
  static const double s1 = 1;
  static const double s2 = 2;
  static const double s4 = 4;
  static const double s6 = 6;
  static const double s8 = 8;
  static const double s10 = 10;
  static const double s12 = 12;
  static const double s14 = 14;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;
  static const double s40 = 40;
  static const double s48 = 48;
  static const double s56 = 56;
  static const double s64 = 64;
  static const double s72 = 72;
  static const double s80 = 80;
  static const double s88 = 88;
  static const double s96 = 96;
  static const double s120 = 120;

  /// Every spacing value in ascending order — handy for the catalog.
  static const List<double> all = <double>[
    s0, s1, s2, s4, s6, s8, s10, s12, s14, s16, s20,
    s24, s32, s40, s48, s56, s64, s72, s80, s88, s96, s120,
  ];
}
