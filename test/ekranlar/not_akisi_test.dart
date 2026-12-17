import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../ekran_goruntuleri/golden_yardimcisi.dart';
import '../yardimcilar/bellek_depolari.dart';
import '../yardimcilar/test_uygulamasi.dart';

void main() {
  setUpAll(yaziTipleriniYukle);
  // #region not_akisi
  testWidgets('kaydedilen not ayrıntıda ve depoda görünür', (tester) async {
    final depo = BellekNotDeposu();
    await tester.pumpWidget(testUygulamasi(notDeposu: depo));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mobil Programlama'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Not ekle'));
    await tester.tap(find.text('Not ekle'));
    await tester.pumpAndSettle();
    const metin = 'Vize: widget ağacı';
    await tester.enterText(find.byType(TextFormField), metin);
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();
    expect(find.text(metin), findsOneWidget);
    final notlar = await depo.dersinNotlari('BLM301');
    expect(notlar.single.metin, metin);
  });
  // #endregion not_akisi
}
