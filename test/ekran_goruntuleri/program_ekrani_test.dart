@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';
import 'package:kampus_cebimde/ekranlar/program_ekrani.dart';
import 'package:kampus_cebimde/model/model.dart';
import 'package:kampus_cebimde/tema.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/ornek_veri.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../yardimcilar/bellek_depolari.dart';
import 'golden_yardimcisi.dart';

FavorilerDurumu _butunGuzDersleri() {
  final favoriler = FavorilerDurumu(BellekFavoriDeposu());
  for (final ders in ornekDersler.donemin(Donem.guz)) {
    favoriler.degistir(ders.kod);
  }
  return favoriler;
}

Widget _uygulama() {
  return MultiProvider(
    providers: [
      Provider<KatalogKaynagi>.value(value: const SahteKatalogKaynagi()),
      ChangeNotifierProvider<FavorilerDurumu>(
        create: (_) => _butunGuzDersleri(),
      ),
    ],
    child: MaterialApp(theme: uygulamaTemasi, home: const ProgramEkrani()),
  );
}

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('program: telefon', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(_uygulama());
    await tester.pump(const Duration(milliseconds: 300));

    await expectLater(
      find.byType(ProgramEkrani),
      matchesGoldenFile('goldens/ekran_program_telefon.png'),
    );
  });

  testWidgets('program: tablet', (tester) async {
    tabletEkraniAyarla(tester);
    await tester.pumpWidget(_uygulama());
    await tester.pump(const Duration(milliseconds: 300));

    await expectLater(
      find.byType(ProgramEkrani),
      matchesGoldenFile('goldens/ekran_program_tablet.png'),
    );
  });
}
