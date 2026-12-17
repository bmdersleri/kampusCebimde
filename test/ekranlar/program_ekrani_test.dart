import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';
import 'package:kampus_cebimde/ekranlar/program_ekrani.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../yardimcilar/bellek_depolari.dart';

const _bekleme = Duration(milliseconds: 300);

Future<void> _programiAc(WidgetTester tester, FavorilerDurumu favoriler) async {
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        Provider<KatalogKaynagi>.value(value: const SahteKatalogKaynagi()),
        ChangeNotifierProvider<FavorilerDurumu>.value(value: favoriler),
      ],
      child: const MaterialApp(home: ProgramEkrani()),
    ),
  );
  await tester.pump(_bekleme);
}

void main() {
  testWidgets('yalnızca yıldızlı güz dersleri görünür', (tester) async {
    final favoriler = FavorilerDurumu(BellekFavoriDeposu())
      ..degistir('BLM301')
      ..degistir('BLM302');
    addTearDown(favoriler.dispose);
    await _programiAc(tester, favoriler);

    expect(find.text('BLM301'), findsWidgets);
    expect(find.text('BLM302'), findsNothing);
    expect(find.text('1 ders'), findsOneWidget);
  });

  testWidgets('favori yoksa boş durum ve katalog eylemi görünür', (
    tester,
  ) async {
    final favoriler = FavorilerDurumu(BellekFavoriDeposu());
    addTearDown(favoriler.dispose);
    await _programiAc(tester, favoriler);

    expect(find.text('Henüz favori ders yok'), findsOneWidget);
    expect(find.text('Kataloğa git'), findsOneWidget);
  });

  testWidgets('ekran açıkken eklenen favori hemen görünür', (tester) async {
    final favoriler = FavorilerDurumu(BellekFavoriDeposu());
    addTearDown(favoriler.dispose);
    await _programiAc(tester, favoriler);
    expect(find.text('BLM307'), findsNothing);

    favoriler.degistir('BLM307');
    await tester.pump();
    expect(find.text('BLM307'), findsWidgets);
    expect(find.text('Henüz favori ders yok'), findsNothing);
  });
}
