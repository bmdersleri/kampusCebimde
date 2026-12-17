import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/bilesenler/veri_yukleyici.dart';
import 'package:kampus_cebimde/veri/kaynak_hatasi.dart';
import 'package:material_ui/material_ui.dart';

import '../ekran_goruntuleri/golden_yardimcisi.dart';

void main() {
  testWidgets('yükleme tamamlanınca sonuç gösterilir', (tester) async {
    telefonEkraniAyarla(tester);
    final sonuc = Completer<int>();
    await tester.pumpWidget(
      MaterialApp(
        home: VeriYukleyici<int>(
          yukle: () => sonuc.future,
          builder: (context, veri) => Text('$veri ders'),
        ),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    sonuc.complete(12);
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('12 ders'), findsOneWidget);
  });

  testWidgets('yükleme hatasında verilen metin gösterilir', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(
      MaterialApp(
        home: VeriYukleyici<int>(
          yukle: () async => throw Exception('Kaynak hatası'),
          hataMetni: 'Dersler yüklenemedi.',
          builder: (context, veri) => Text('$veri ders'),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Dersler yüklenemedi.'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('aynı konumda yeni builder yüklemeyi yinelemez', (tester) async {
    telefonEkraniAyarla(tester);
    var cagri = 0;
    Future<int> yukle() async {
      cagri++;
      return 12;
    }

    Widget uygulama(String ad) => MaterialApp(
      home: VeriYukleyici<int>(
        yukle: yukle,
        builder: (context, veri) => Text('$veri $ad'),
      ),
    );
    await tester.pumpWidget(uygulama('ders'));
    await tester.pump();
    expect(find.text('12 ders'), findsOneWidget);
    await tester.pumpWidget(uygulama('kayıt'));
    expect(find.text('12 kayıt'), findsOneWidget);
    expect(cagri, 1);
  });

  testWidgets('yeniden dene yeni yükleme başlatır, eski hata gizlenir', (
    tester,
  ) async {
    telefonEkraniAyarla(tester);
    const gecikme = Duration(milliseconds: 300);
    var cagri = 0;
    Future<int> yukle() async {
      cagri++;
      await Future<void>.delayed(gecikme);
      if (cagri == 1) {
        throw const KaynakHatasi('Sunucu zamanında yanıt vermedi.');
      }
      return 12;
    }

    await tester.pumpWidget(
      MaterialApp(
        home: VeriYukleyici<int>(
          yukle: yukle,
          builder: (context, veri) => Text('$veri ders'),
        ),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(gecikme);
    expect(find.text('Sunucu zamanında yanıt vermedi.'), findsOneWidget);
    expect(find.text('Yeniden dene'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    await tester.tap(find.text('Yeniden dene'));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Sunucu zamanında yanıt vermedi.'), findsNothing);
    expect(find.text('Yeniden dene'), findsNothing);

    await tester.pump(gecikme);
    expect(find.text('12 ders'), findsOneWidget);
    expect(cagri, 2);
  });

  testWidgets('yeni Future beklenirken anlık görüntü eski hatayı taşır', (
    tester,
  ) async {
    final goruntuler = <(ConnectionState, Object?)>[];
    Widget kur(Future<int> istek) => FutureBuilder<int>(
      future: istek,
      builder: (context, durum) {
        goruntuler.add((durum.connectionState, durum.error));
        return const SizedBox();
      },
    );
    const hata = KaynakHatasi('Sunucu zamanında yanıt vermedi.');
    final ilk = Completer<int>();
    await tester.pumpWidget(kur(ilk.future));
    ilk.completeError(hata);
    await tester.pump();
    await tester.pump();
    await tester.pumpWidget(kur(Completer<int>().future));
    expect(goruntuler, [
      (ConnectionState.waiting, null),
      (ConnectionState.done, hata),
      (ConnectionState.waiting, hata),
    ]);
  });

  testWidgets('KaynakHatasi dışındaki hatada hataMetni gösterilir', (
    tester,
  ) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(
      MaterialApp(
        home: VeriYukleyici<int>(
          yukle: () async => throw StateError('beklenmeyen'),
          hataMetni: 'Dersler yüklenemedi.',
          builder: (context, veri) => Text('$veri ders'),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Dersler yüklenemedi.'), findsOneWidget);
    expect(find.text('Yeniden dene'), findsOneWidget);
  });
}
