// Pixel-verification harness (Flutter side).
//
// Loads the real Google Sans font, renders each specimen at its NATURAL
// (hug-content) size, and writes:
//   .pixel/flutter/<name>.png   — render at <scale>x device pixels
//   .pixel/flutter/<name>.json  — {"w":logicalW,"h":logicalH,"scale":S}
// so tool/pixel_diff.js can size-match the Figma export and diff.
//
//   flutter test test/golden/pixel_render.dart
//
// Add a Specimen per component variant (name maps to a Figma node exported by
// tool/figma_export + diffed by tool/pixel_diff.js).

import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poppa_ui/poppa_ui.dart';

const String _fontsDir =
    '/Users/charunmeedate/dev/poppa-newflow/packages/poppa_ui/fonts';

const String _lucideTtf =
    '/Users/charunmeedate/.pub-cache/hosted/pub.dev/lucide_icons_flutter-3.1.14+2/assets/lucide.ttf';

// Sync read: async dart:io does not progress in flutter_test's fake-async zone
// (that was the 10-min hang). Future.value keeps addFont eager.
void _addSync(FontLoader loader, String path) =>
    loader.addFont(Future<ByteData>.value(
        ByteData.sublistView(File(path).readAsBytesSync())));

Future<void> _loadFonts() async {
  final FontLoader gs = FontLoader('packages/poppa_ui/Google Sans');
  for (final String f in const [
    'GoogleSans-Regular.ttf',
    'GoogleSans-Medium.ttf',
    'GoogleSans-Bold.ttf',
  ]) {
    _addSync(gs, '$_fontsDir/$f');
  }
  await gs.load();

  // Lucide icon font — IconData uses family 'Lucide' + package, so the resolved
  // family is 'packages/lucide_icons_flutter/Lucide'. Without this, icons render
  // as missing-glyph boxes in golden tests.
  final FontLoader lucide = FontLoader('packages/lucide_icons_flutter/Lucide');
  _addSync(lucide, _lucideTtf);
  await lucide.load();
}

class Specimen {
  const Specimen({
    required this.name,
    required this.builder,
    this.scale = 3.0,
    this.background = const Color(0x00000000),
  });

  final String name;
  final double scale;
  final Color background;
  final WidgetBuilder builder;
}

/// Hug-content render manifest. `name` = Figma export basename.
final List<Specimen> kSpecimens = <Specimen>[
  Specimen(
    name: 'button__primary_lg_default',
    builder: (_) => const PoppaButton(label: 'Button'),
  ),
  Specimen(
    name: 'button__secondary_lg_default',
    builder: (_) => const PoppaButton(label: 'Button', type: PoppaButtonType.secondary),
  ),
  Specimen(
    name: 'button__danger_lg_default',
    builder: (_) => const PoppaButton(label: 'Button', type: PoppaButtonType.danger),
  ),
  // Non-text components — pure geometry/color, no font noise.
  Specimen(
    name: 'stepper__5_light_p3',
    builder: (_) => const PoppaStepper(totalSteps: 5, currentStep: 3),
  ),
  Specimen(
    name: 'stepper__5_light_p5',
    builder: (_) => const PoppaStepper(totalSteps: 5, currentStep: 5),
  ),
  Specimen(
    name: 'radio__selected_md',
    builder: (_) => const PoppaRadio(selected: true),
  ),
  Specimen(
    name: 'checkbox__selected_md',
    builder: (_) => const PoppaCheckbox(selected: true),
  ),
  Specimen(
    name: 'checkcircle__selected_lg',
    builder: (_) => const PoppaCheckCircle(selected: true, size: PoppaControlSize.lg),
  ),
  Specimen(
    name: 'badge__brand_md_filled',
    builder: (_) => const PoppaBadge(label: 'Label'),
  ),
  // Text components — exact Figma strings; <2px width floor expected.
  Specimen(
    name: 'tab__active_md',
    builder: (_) => const PoppaTab(label: 'Tab', selected: true),
  ),
  Specimen(
    name: 'tag__brand_default_md',
    builder: (_) => const PoppaTag(label: 'Tag'),
  ),
  Specimen(
    name: 'toast__brand_filled_noicon',
    builder: (_) => const PoppaToast(label: 'Toast', type: PoppaToastType.brand),
  ),
  Specimen(
    name: 'input__default_md',
    builder: (_) => const SizedBox(
      width: 358,
      child: PoppaInput(label: 'Heading', placeholder: 'Input'),
    ),
  ),
  Specimen(
    name: 'searchbar__default_md_border',
    builder: (_) => const SizedBox(
      width: 358,
      child: PoppaSearchBar(placeholder: 'Input'),
    ),
  ),
  // Composites + assets
  Specimen(
    name: 'topnav__light_center_single',
    builder: (_) => SizedBox(
      width: 390,
      child: PoppaTopNavBar(title: 'Heading', onLeading: () {}, onTrailing: () {}),
    ),
  ),
  Specimen(
    name: 'modal__action',
    builder: (_) => SizedBox(
      width: 326,
      child: PoppaModal(
        title: 'Heading',
        description: 'Description',
        primaryLabel: 'Button',
        secondaryLabel: 'Button',
        onPrimary: () {},
        onSecondary: () {},
      ),
    ),
  ),
  Specimen(
    name: 'flag__th',
    builder: (_) => const PoppaFlag('TH', size: 24),
  ),
  Specimen(
    name: 'image__placeholder',
    builder: (_) => const SizedBox(width: 128, height: 128, child: PoppaImage()),
  ),
];

Future<void> _render(WidgetTester tester, Specimen s) async {
  final GlobalKey key = GlobalKey();
  // MaterialApp provides everything TextField-based widgets need in a test
  // (MaterialLocalizations, Overlay, Directionality, MediaQuery) — without it
  // Input/Search throw and paint a red error box. No Scaffold, so the specimen
  // keeps its own transparent surround.
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: PoppaTheme.light,
      home: Align(
        alignment: Alignment.topLeft,
        child: RepaintBoundary(
          key: key,
          child: ColoredBox(
            color: s.background,
            // MaterialApp gives Localizations/Overlay; this Material gives the
            // Material ancestor TextField also needs. Transparency = no visual change.
            child: Material(
              type: MaterialType.transparency,
              child: Builder(builder: s.builder),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  expect(tester.takeException(), isNull, reason: 'render error in ${s.name}');

  // PNG encoding (toByteData) does async work through the engine, which only
  // progresses inside runAsync() — without it the future never completes.
  late Uint8List bytes;
  late Size size;
  await tester.runAsync(() async {
    final RenderRepaintBoundary boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    size = boundary.size;
    final ui.Image image = await boundary.toImage(pixelRatio: s.scale);
    final ByteData png =
        (await image.toByteData(format: ui.ImageByteFormat.png))!;
    bytes = png.buffer.asUint8List();
    image.dispose();
  });

  final Directory dir = Directory('.pixel/flutter')..createSync(recursive: true);
  File('${dir.path}/${s.name}.png').writeAsBytesSync(bytes);
  File('${dir.path}/${s.name}.json').writeAsStringSync(jsonEncode({
    'w': size.width,
    'h': size.height,
    'scale': s.scale,
  }));
  // ignore: avoid_print
  print('rendered ${s.name}  ${size.width}x${size.height} @${s.scale}x');
}

void main() {
  testWidgets('render specimens to PNG (with Google Sans)', (tester) async {
    await _loadFonts();
    tester.view.physicalSize = const Size(4000, 4000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    for (final Specimen s in kSpecimens) {
      await _render(tester, s);
    }
  });
}
