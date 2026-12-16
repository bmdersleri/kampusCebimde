import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/bilesenler/veri_yukleyici.dart';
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
}
