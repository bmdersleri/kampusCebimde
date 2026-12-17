import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ornekler/yukari_tasima.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('katalog panelindeki yıldız özet panelini değiştirir', (
    tester,
  ) async {
    await tester.pumpWidget(const YukariTasimaOrnegi());
    expect(find.text('0 favori: {}'), findsOneWidget);

    final yildiz = find.descendant(
      of: find.widgetWithText(ListTile, 'BLM303'),
      matching: find.byType(IconButton),
    );
    await tester.tap(yildiz);
    await tester.pump();
    expect(find.text('1 favori: {BLM303}'), findsOneWidget);
    expect(find.byIcon(Icons.star), findsOneWidget);

    await tester.tap(yildiz);
    await tester.pump();
    expect(find.text('0 favori: {}'), findsOneWidget);
    expect(find.byIcon(Icons.star), findsNothing);
  });
}
