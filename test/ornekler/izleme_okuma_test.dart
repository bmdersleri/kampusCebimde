import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ornekler/izleme_okuma.dart';

void main() {
  testWidgets('watch, select ve read farklı sayıda yeniden çizilir', (
    tester,
  ) async {
    final cizimler = <String, int>{};
    void cizildi(String ad) => cizimler[ad] = (cizimler[ad] ?? 0) + 1;

    await tester.pumpWidget(IzlemeOkumaOrnegi(cizildi: cizildi));
    expect(cizimler, {
      'izleyen': 1,
      'secen': 1,
      'okuyan BLM301': 1,
      'okuyan BLM303': 1,
    });

    await tester.tap(find.text('BLM303'));
    await tester.pump();
    expect(find.text('1 favori'), findsOneWidget);
    expect(cizimler, {
      'izleyen': 2,
      'secen': 1,
      'okuyan BLM301': 1,
      'okuyan BLM303': 1,
    });

    await tester.tap(find.text('BLM301'));
    await tester.pump();
    expect(find.text('2 favori'), findsOneWidget);
    expect(cizimler, {
      'izleyen': 3,
      'secen': 2,
      'okuyan BLM301': 1,
      'okuyan BLM303': 1,
    });
  });
}
