import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poppa_ui/poppa_ui.dart';

void main() {
  test('spacing scale matches Figma (22 steps)', () {
    expect(PoppaSpacing.s16, 16);
    expect(PoppaSpacing.all.length, 22);
  });

  test('radius scale matches Figma (incl. rounded = 9999)', () {
    expect(PoppaRadius.rounded, 9999);
    expect(PoppaRadius.all.length, 10);
  });

  test('border width scale matches Figma (6 steps)', () {
    expect(PoppaBorderWidth.all, <double>[0, 1, 2, 4, 6, 8]);
  });

  test('typography has 33 styles, all Google Sans', () {
    // Display 4 + Heading 6 + Body 12 + Link 4 + Label 4 + Button 3 = 33.
    expect(PoppaTypography.all.length, 33);
    expect(PoppaTypography.bodyLgRegular.fontFamily, 'packages/poppa_ui/Google Sans');
    expect(PoppaTypography.bodyLgRegular.fontSize, 16);
  });

  test('brand color is poppa #ff5900', () {
    expect(PoppaColors.textBrandDefault, const Color(0xFFFF5900));
    expect(PoppaPalette.all.length, 276);
    expect(PoppaAlias.all.length, 106);
    expect(PoppaColors.all.length, 129);
  });
}
