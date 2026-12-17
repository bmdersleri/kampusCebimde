@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/bilesenler/duyuru_satiri.dart';
import 'package:kampus_cebimde/ekranlar/duyurular_ekrani.dart';
import 'package:kampus_cebimde/model/model.dart';
import 'package:kampus_cebimde/tema.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'golden_yardimcisi.dart';

class _DuyurusuzKaynak implements KatalogKaynagi {
  @override
  Future<List<Ders>> dersleriGetir() async => [];

  @override
  Future<List<Duyuru>> duyurulariGetir() async => [];
}

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('duyuruların telefon görünümü', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(
      Provider<KatalogKaynagi>.value(
        value: const SahteKatalogKaynagi(),
        child: MaterialApp(
          theme: uygulamaTemasi,
          home: const DuyurularEkrani(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(DuyuruSatiri), findsNWidgets(6));
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/ekran_duyurular.png'),
    );
  });

  testWidgets('duyuru yokken boş durum gösterilir', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(
      Provider<KatalogKaynagi>.value(
        value: _DuyurusuzKaynak(),
        child: MaterialApp(
          theme: uygulamaTemasi,
          home: const DuyurularEkrani(),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Henüz duyuru yok'), findsOneWidget);
    expect(find.byType(DuyuruSatiri), findsNothing);
  });
}
