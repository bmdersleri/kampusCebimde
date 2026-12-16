@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ekranlar/not_ekle_ekrani.dart';
import 'package:kampus_cebimde/tema.dart';
import 'package:kampus_cebimde/veri/ornek_veri.dart';
import 'package:material_ui/material_ui.dart';

import 'golden_yardimcisi.dart';

Widget _uygulama() => MaterialApp(
  theme: uygulamaTemasi,
  home: NotEkleEkrani(
    ders: ornekDersler.first,
    saat: () => DateTime(2027, 2, 15, 10, 30),
  ),
);

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('not formu: boş kayıt hatası', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(_uygulama());
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();
    expect(find.text('Not boş olamaz.'), findsOneWidget);

    await expectLater(
      find.byType(NotEkleEkrani),
      matchesGoldenFile('goldens/ekran_not_formu_hata.png'),
    );
  });

  testWidgets('not formu: kaydedilmiş not ve bildirim', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(_uygulama());
    await tester.enterText(find.byType(TextField), 'Ara sınav 3. haftada');
    await tester.tap(find.text('Kaydet'));
    await tester.pumpAndSettle();
    expect(find.text('15.02.2027'), findsOneWidget);
    expect(find.text('Not kaydedildi.'), findsOneWidget);

    await expectLater(
      find.byType(NotEkleEkrani),
      matchesGoldenFile('goldens/ekran_not_formu.png'),
    );
  });
}
