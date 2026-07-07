/// Border-width scale — mirrors the Figma "Border Width" page 1:1.
///
/// Figma token name: `border width/{value}`. Values in logical pixels.
/// Source: [PP] Design System · page "Border Width".
abstract final class PoppaBorderWidth {
  const PoppaBorderWidth._();

  static const double w0 = 0;
  static const double w1 = 1;
  static const double w2 = 2;
  static const double w4 = 4;
  static const double w6 = 6;
  static const double w8 = 8;

  static const List<double> all = <double>[w0, w1, w2, w4, w6, w8];
}
