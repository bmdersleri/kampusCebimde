import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/bilesenler/ders_karti.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';
import 'package:kampus_cebimde/main.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:kampus_cebimde/yonlendirme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../ekran_goruntuleri/golden_yardimcisi.dart';
import '../yardimcilar/bellek_depolari.dart';

Finder kart(String kod) => find.byWidgetPredicate(
  (widget) => widget is DersKarti && widget.ders.kod == kod,
);

Finder yildiz(String kod, IconData simge) =>
    find.descendant(of: kart(kod), matching: find.byIcon(simge));

Future<void> kataloguAc(WidgetTester tester) async {
  telefonEkraniAyarla(tester);
  final yonlendirici = yonlendiriciOlustur();
  addTearDown(yonlendirici.dispose);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        Provider<KatalogKaynagi>.value(value: const SahteKatalogKaynagi()),
        ChangeNotifierProvider<FavorilerDurumu>(
          create: (_) => FavorilerDurumu(BellekFavoriDeposu()),
        ),
      ],
      child: KampusCebimdeUygulamasi(yonlendirici: yonlendirici),
    ),
  );
  await tester.pump(const Duration(milliseconds: 300));
}

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('arama kalkınca yıldız aynı dersle yeni konuma geçer', (
    tester,
  ) async {
    await kataloguAc(tester);
    await tester.enterText(find.byType(TextField), 'veri');
    await tester.pump();
    await tester.tap(yildiz('BLM303', Icons.star_border));
    await tester.pump();
    await tester.enterText(find.byType(TextField), '');
    await tester.pump();
    expect(yildiz('BLM303', Icons.star), findsOneWidget);
    expect(yildiz('BLM301', Icons.star_border), findsOneWidget);
  });

  testWidgets('listeden çıkan dersin yıldızı korunur', (tester) async {
    await kataloguAc(tester);
    await tester.tap(yildiz('BLM301', Icons.star_border));
    await tester.pump();
    expect(yildiz('BLM301', Icons.star), findsOneWidget);
    await tester.tap(find.text('Bahar'));
    await tester.pump();
    expect(kart('BLM301'), findsNothing);
    await tester.tap(find.text('Tümü'));
    await tester.pump();
    expect(yildiz('BLM301', Icons.star), findsOneWidget);
  });

  testWidgets('önbellek bölgesinden çıkan kartın yıldızı korunur', (
    tester,
  ) async {
    await kataloguAc(tester);
    await tester.tap(yildiz('BLM301', Icons.star_border));
    await tester.pump();
    await tester.drag(find.byType(ListView), const Offset(0, -1100));
    await tester.pumpAndSettle();
    expect(kart('BLM301'), findsNothing);
    await tester.drag(find.byType(ListView), const Offset(0, 1100));
    await tester.pumpAndSettle();
    expect(yildiz('BLM301', Icons.star), findsOneWidget);
  });
}
