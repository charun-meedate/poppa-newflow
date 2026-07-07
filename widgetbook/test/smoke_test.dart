import 'package:flutter_test/flutter_test.dart';
import 'package:poppa_widgetbook/main.dart';

void main() {
  testWidgets('Widgetbook catalog boots without errors', (tester) async {
    await tester.pumpWidget(const PoppaWidgetbook());
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
