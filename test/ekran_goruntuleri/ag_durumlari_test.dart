@Tags(['golden'])
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';
import 'package:kampus_cebimde/main.dart';
import 'package:kampus_cebimde/veri/ag_katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/yonlendirme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../yardimcilar/bellek_depolari.dart';
import 'golden_yardimcisi.dart';

Future<void> _uygulamayiAc(WidgetTester tester, MockClient istemci) async {
  telefonEkraniAyarla(tester);
  final yonlendirici = yonlendiriciOlustur();
  addTearDown(yonlendirici.dispose);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        Provider<KatalogKaynagi>.value(
          value: AgKatalogKaynagi(istemci: istemci),
        ),
        ChangeNotifierProvider<FavorilerDurumu>(
          create: (_) => FavorilerDurumu(BellekFavoriDeposu()),
        ),
      ],
      child: KampusCebimdeUygulamasi(yonlendirici: yonlendirici),
    ),
  );
  await tester.pump();
  await tester.pump();
}

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('bağlantı yokken katalogda hata ve yeniden dene', (tester) async {
    await _uygulamayiAc(
      tester,
      MockClient(
        (istek) async => throw http.ClientException('Bağlantı yok', istek.url),
      ),
    );

    expect(
      find.text('Sunucuya bağlanılamadı. İnternet bağlantınızı denetleyin.'),
      findsOneWidget,
    );
    expect(find.text('Yeniden dene'), findsOneWidget);
    await expectLater(
      find.byType(KampusCebimdeUygulamasi),
      matchesGoldenFile('goldens/ekran_ag_hatasi.png'),
    );
  });

  testWidgets('duyuru listesi boşken boş durum', (tester) async {
    final dersler = File('veri/dersler.json').readAsBytesSync();
    await _uygulamayiAc(
      tester,
      MockClient((istek) async {
        if (istek.url.pathSegments.last == 'dersler.json') {
          return http.Response.bytes(dersler, 200);
        }
        return http.Response.bytes(utf8.encode('[]'), 200);
      }),
    );
    await tester.tap(find.widgetWithText(NavigationDestination, 'Duyurular'));
    await tester.pump();
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.text('Henüz duyuru yok'), findsOneWidget);
    await expectLater(
      find.byType(KampusCebimdeUygulamasi),
      matchesGoldenFile('goldens/ekran_duyurular_bos.png'),
    );
  });
}
