import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:kampus_cebimde/bilesenler/ders_karti.dart';
import 'package:kampus_cebimde/bilesenler/favori_dugmesi.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';
import 'package:kampus_cebimde/ekranlar/ders_ayrinti_ekrani.dart';
import 'package:kampus_cebimde/ekranlar/duyurular_ekrani.dart';
import 'package:kampus_cebimde/ekranlar/not_ekle_ekrani.dart';
import 'package:kampus_cebimde/ekranlar/program_ekrani.dart';
import 'package:kampus_cebimde/main.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/not_deposu.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:kampus_cebimde/yonlendirme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'ekran_goruntuleri/golden_yardimcisi.dart';
import 'yardimcilar/bellek_depolari.dart';

const _bekleme = Duration(milliseconds: 300);
const _notMetni = 'Ara sınav 3. haftada.';

Future<GoRouter> _uygulamayiAc(
  WidgetTester tester, {
  BellekNotDeposu? notlar,
}) async {
  telefonEkraniAyarla(tester);
  final yonlendirici = yonlendiriciOlustur();
  addTearDown(yonlendirici.dispose);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        Provider<KatalogKaynagi>.value(value: const SahteKatalogKaynagi()),
        Provider<NotDeposu>.value(value: notlar ?? BellekNotDeposu()),
        ChangeNotifierProvider<FavorilerDurumu>(
          create: (_) => FavorilerDurumu(BellekFavoriDeposu()),
        ),
      ],
      child: KampusCebimdeUygulamasi(yonlendirici: yonlendirici),
    ),
  );
  await tester.pump(_bekleme);
  return yonlendirici;
}

String _konum(GoRouter yonlendirici) =>
    yonlendirici.routerDelegate.currentConfiguration.uri.toString();

Future<void> _ayrintiyiAc(WidgetTester tester) async {
  await tester.tap(find.text('Mobil Programlama'));
  await tester.pump();
  await tester.pump(_bekleme);
  await tester.pumpAndSettle();
}

Future<void> _formuAc(WidgetTester tester) async {
  await tester.tap(find.text('Not ekle'));
  await tester.pumpAndSettle();
}

Future<void> _notKaydet(WidgetTester tester) async {
  await _formuAc(tester);
  await tester.enterText(find.byType(TextField), '  $_notMetni  ');
  await tester.tap(find.text('Kaydet'));
  await tester.pumpAndSettle();
}

Future<void> _sekmeSec(WidgetTester tester, String etiket) async {
  await tester.tap(find.widgetWithText(NavigationDestination, etiket));
  await tester.pump();
  await tester.pump(_bekleme);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('katalog kartı ayrıntıyı açar, geri kataloğa döner', (
    tester,
  ) async {
    final yonlendirici = await _uygulamayiAc(tester);
    await _ayrintiyiAc(tester);

    expect(_konum(yonlendirici), '/katalog/ders/BLM301');
    expect(find.text('Bu derse henüz not eklenmedi.'), findsOneWidget);
    expect(find.byType(BackButton), findsOneWidget);
    expect(await tester.binding.handlePopRoute(), isTrue);
    await tester.pumpAndSettle();
    expect(_konum(yonlendirici), '/katalog');
  });

  testWidgets('yıldıza dokunmak ayrıntıyı açmaz', (tester) async {
    final yonlendirici = await _uygulamayiAc(tester);
    await tester.tap(find.byType(FavoriDugmesi).first);
    await tester.pumpAndSettle();

    expect(_konum(yonlendirici), '/katalog');
    expect(find.byIcon(Icons.star), findsOneWidget);
  });

  testWidgets('sekme değişince arama korunur, geri sekme değiştirmez', (
    tester,
  ) async {
    final yonlendirici = await _uygulamayiAc(tester);
    await tester.enterText(find.byType(TextField), 'veri');
    await tester.pump();
    await _sekmeSec(tester, 'Program');
    await _sekmeSec(tester, 'Katalog');

    final arama = tester.widget<TextField>(find.byType(TextField));
    expect(arama.controller!.text, 'veri');
    expect(find.byType(DersKarti), findsNWidgets(2));
    expect(await tester.binding.handlePopRoute(), isFalse);
    expect(_konum(yonlendirici), '/katalog');
  });

  testWidgets('etkin sekmeye yeniden dokunmak dalın kökünü açar', (
    tester,
  ) async {
    final yonlendirici = await _uygulamayiAc(tester);
    await _ayrintiyiAc(tester);
    await _sekmeSec(tester, 'Katalog');

    expect(_konum(yonlendirici), '/katalog');
  });

  testWidgets('dallar tembel kurulur ve ziyaret edilince ağaçta kalır', (
    tester,
  ) async {
    await _uygulamayiAc(tester);
    expect(find.byType(ProgramEkrani, skipOffstage: false), findsNothing);
    expect(find.byType(DuyurularEkrani, skipOffstage: false), findsNothing);

    await _sekmeSec(tester, 'Program');
    expect(find.byType(ProgramEkrani), findsOneWidget);
    expect(find.byType(DersKarti), findsNothing);
    expect(find.byType(DersKarti, skipOffstage: false), findsWidgets);
  });

  testWidgets('bilinmeyen ders kodu ile bilinmeyen yol ayrı gösterilir', (
    tester,
  ) async {
    final yonlendirici = await _uygulamayiAc(tester);
    yonlendirici.go('/katalog/ders/XYZ999');
    await tester.pump();
    await tester.pump(_bekleme);
    await tester.pumpAndSettle();
    expect(find.text('Ders bulunamadı'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Not ekle'), findsNothing);

    yonlendirici.go('/olmayan');
    await tester.pumpAndSettle();
    expect(find.text('Sayfa bulunamadı'), findsWidgets);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets('ayrıntı adresi tek başına dersi ve katalog atasını açar', (
    tester,
  ) async {
    telefonEkraniAyarla(tester);
    final yonlendirici = yonlendiriciOlustur();
    addTearDown(yonlendirici.dispose);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<KatalogKaynagi>.value(value: const SahteKatalogKaynagi()),
          Provider<NotDeposu>.value(value: BellekNotDeposu()),
          ChangeNotifierProvider<FavorilerDurumu>(
            create: (_) => FavorilerDurumu(BellekFavoriDeposu()),
          ),
        ],
        child: KampusCebimdeUygulamasi(yonlendirici: yonlendirici),
      ),
    );
    yonlendirici.go('/katalog/ders/BLM305');
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsWidgets);
    await tester.pump(_bekleme);
    await tester.pumpAndSettle();

    expect(find.text('İşletim Sistemleri'), findsOneWidget);
    expect(find.byType(BackButton), findsOneWidget);
    expect(await tester.binding.handlePopRoute(), isTrue);
    await tester.pumpAndSettle();
    expect(_konum(yonlendirici), '/katalog');
  });

  testWidgets('kayıt sonucu ve bildirim ayrıntıda görünür', (tester) async {
    final notlar = BellekNotDeposu();
    await _uygulamayiAc(tester, notlar: notlar);
    await _ayrintiyiAc(tester);
    await _notKaydet(tester);

    expect(find.byType(NotEkleEkrani), findsNothing);
    expect(find.text(_notMetni), findsOneWidget);
    expect(find.text('Not kaydedildi.'), findsOneWidget);
    final kayitli = await notlar.dersinNotlari('BLM301');
    expect(kayitli.single.metin, _notMetni);
  });

  testWidgets('geri isteği boş formu kapatır, dolu formda onay ister', (
    tester,
  ) async {
    await _uygulamayiAc(tester);
    await _ayrintiyiAc(tester);
    await _formuAc(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(NotEkleEkrani), findsNothing);
    expect(find.byType(AlertDialog), findsNothing);

    await _formuAc(tester);
    await tester.enterText(find.byType(TextField), _notMetni);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Not kaydedilmedi'), findsOneWidget);
    await tester.tap(find.text('Yazmaya devam et'));
    await tester.pumpAndSettle();
    expect(find.text(_notMetni), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Not kaydedilmedi'), findsOneWidget);
    await tester.tap(find.text('Sil ve çık'));
    await tester.pumpAndSettle();
    expect(find.byType(NotEkleEkrani), findsNothing);
    expect(find.text('Bu derse henüz not eklenmedi.'), findsOneWidget);
  });

  testWidgets('ayrıntıdan çıkıp dönünce notlar yerinde kalır', (tester) async {
    await _uygulamayiAc(tester);
    await _ayrintiyiAc(tester);
    await _notKaydet(tester);
    expect(find.text(_notMetni), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await _ayrintiyiAc(tester);
    expect(find.text(_notMetni), findsOneWidget);
    expect(find.text('Bu derse henüz not eklenmedi.'), findsNothing);
  });

  testWidgets('katalogdaki yıldız ayrıntıda ve programda görünür', (
    tester,
  ) async {
    await _uygulamayiAc(tester);
    final kart = find.byWidgetPredicate(
      (widget) => widget is DersKarti && widget.ders.kod == 'BLM301',
    );
    await tester.tap(
      find.descendant(of: kart, matching: find.byType(FavoriDugmesi)),
    );
    await tester.pump();
    await _ayrintiyiAc(tester);

    expect(
      find.descendant(
        of: find.byType(DersAyrintiEkrani),
        matching: find.byTooltip('Favorilerden çıkar'),
      ),
      findsOneWidget,
    );
    await _sekmeSec(tester, 'Program');
    expect(find.text('Henüz favori ders yok'), findsNothing);
    expect(
      find.descendant(
        of: find.byType(ProgramEkrani),
        matching: find.text('BLM301'),
      ),
      findsWidgets,
    );
  });

  testWidgets('boş programdaki eylem kataloğu açar', (tester) async {
    final yonlendirici = await _uygulamayiAc(tester);
    await _sekmeSec(tester, 'Program');
    expect(find.text('Henüz favori ders yok'), findsOneWidget);

    await tester.tap(find.text('Kataloğa git'));
    await tester.pump();
    await tester.pump(_bekleme);
    await tester.pumpAndSettle();
    expect(_konum(yonlendirici), '/katalog');
    expect(find.byType(DersKarti), findsWidgets);
  });
}
