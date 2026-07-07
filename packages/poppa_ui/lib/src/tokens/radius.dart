import 'package:flutter/widgets.dart';

/// Corner-radius scale — mirrors the Figma "Radius" page 1:1.
///
/// Figma token name: `radius/{value}` (plus `radius/rounded` = 9999 for fully
/// rounded / pill shapes). Values are in logical pixels.
/// Source: [PP] Design System · page "Radius".
abstract final class PoppaRadius {
  const PoppaRadius._();

  static const double r0 = 0;
  static const double r2 = 2;
  static const double r4 = 4;
  static const double r6 = 6;
  static const double r8 = 8;
  static const double r12 = 12;
  static const double r16 = 16;
  static const double r24 = 24;
  static const double r32 = 32;

  /// Fully rounded (pill / circle). Figma uses 9999.
  static const double rounded = 9999;

  static const List<double> all = <double>[
    r0, r2, r4, r6, r8, r12, r16, r24, r32, rounded,
  ];

  // --- Convenience BorderRadius helpers (all corners) ---
  static const BorderRadius br0 = BorderRadius.all(Radius.circular(r0));
  static const BorderRadius br2 = BorderRadius.all(Radius.circular(r2));
  static const BorderRadius br4 = BorderRadius.all(Radius.circular(r4));
  static const BorderRadius br6 = BorderRadius.all(Radius.circular(r6));
  static const BorderRadius br8 = BorderRadius.all(Radius.circular(r8));
  static const BorderRadius br12 = BorderRadius.all(Radius.circular(r12));
  static const BorderRadius br16 = BorderRadius.all(Radius.circular(r16));
  static const BorderRadius br24 = BorderRadius.all(Radius.circular(r24));
  static const BorderRadius br32 = BorderRadius.all(Radius.circular(r32));
  static const BorderRadius brRounded =
      BorderRadius.all(Radius.circular(rounded));
}
