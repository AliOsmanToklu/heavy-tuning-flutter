import 'package:flutter_test/flutter_test.dart';

import 'package:heavytuning/app.dart';

void main() {
  testWidgets('Heavy Tuning katalog acilir', (WidgetTester tester) async {
    await tester.pumpWidget(const HeavyTuningApp());
    await tester.pumpAndSettle();

    expect(find.text('Heavy Tuning Katalog'), findsOneWidget);
    expect(find.text('Sepete Ekle'), findsWidgets);
  });
}
