import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ekranlar/not_ekle_ekrani.dart';
import 'package:kampus_cebimde/tema.dart';
import 'package:kampus_cebimde/veri/ornek_veri.dart';
import 'package:material_ui/material_ui.dart';

import '../ekran_goruntuleri/golden_yardimcisi.dart';

Widget _uygulama() => MaterialApp(
  theme: uygulamaTemasi,
  home: NotEkleEkrani(
    ders: ornekDersler.first,
    saat: () => DateTime(2027, 2, 15, 10, 30),
  ),
);

String _alanMetni(WidgetTester tester) =>
    tester.widget<TextField>(find.byType(TextField)).controller!.text;

void main() {
  testWidgets('boş kayıt hata gösterir ve alanı odaklar', (tester) async {
    await tester.pumpWidget(_uygulama());
    await tester.tap(find.text('Kaydet'));
    await tester.pump();

    expect(find.text('Not boş olamaz.'), findsOneWidget);
    expect(find.byType(Card), findsNothing);
    final alan = tester.widget<EditableText>(find.byType(EditableText));
    expect(alan.focusNode.hasFocus, isTrue);
  });

  testWidgets('metin kayıttan önce okunur ve kayıt formu sıfırlar', (
    tester,
  ) async {
    await tester.pumpWidget(_uygulama());
    await tester.enterText(find.byType(TextField), ' Ara sınav 3. haftada ');
    expect(_alanMetni(tester), ' Ara sınav 3. haftada ');

    await tester.tap(find.text('Kaydet'));
    await tester.pump();

    expect(find.text('Ara sınav 3. haftada'), findsOneWidget);
    expect(find.text('15.02.2027'), findsOneWidget);
    expect(_alanMetni(tester), isEmpty);
    expect(find.text('Not boş olamaz.'), findsNothing);
    final alan = tester.widget<EditableText>(find.byType(EditableText));
    expect(alan.focusNode.hasFocus, isFalse);

    await tester.pumpAndSettle();
    expect(find.text('Not kaydedildi.'), findsOneWidget);
  });

  testWidgets('metin varken yeniden kurulan form boş kaydı yine reddeder', (
    tester,
  ) async {
    await tester.pumpWidget(_uygulama());
    await tester.enterText(find.byType(TextField), 'Ara sınav 3. haftada');
    await tester.pumpWidget(_uygulama());

    await tester.tap(find.text('Kaydet'));
    await tester.pump();
    expect(find.byType(Card), findsOneWidget);

    await tester.enterText(find.byType(TextField), '');
    await tester.tap(find.text('Kaydet'));
    await tester.pump();

    expect(find.text('Not boş olamaz.'), findsOneWidget);
    expect(find.byType(Card), findsOneWidget);
  });

  testWidgets('alan 501 ASCII karakteri 500 ile sınırlar', (tester) async {
    await tester.pumpWidget(_uygulama());
    await tester.enterText(find.byType(TextField), 'a' * 501);
    expect(_alanMetni(tester), 'a' * 500);
  });

  testWidgets('temizleme yalnızca Sil ile onaylandığında metni siler', (
    tester,
  ) async {
    await tester.pumpWidget(_uygulama());
    await tester.tap(find.text('Temizle'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);

    await tester.enterText(find.byType(TextField), 'Ara sınav 3. haftada');
    await tester.tap(find.text('Temizle'));
    await tester.pumpAndSettle();
    expect(find.text('Not silinsin mi?'), findsOneWidget);
    await tester.tap(find.text('Vazgeç'));
    await tester.pumpAndSettle();
    expect(_alanMetni(tester), 'Ara sınav 3. haftada');

    await tester.tap(find.text('Temizle'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sil'));
    await tester.pumpAndSettle();
    expect(_alanMetni(tester), isEmpty);
    expect(find.text('Not boş olamaz.'), findsNothing);
  });

  testWidgets('klavye açılınca form gövdesi küçülür ve kaydırılır', (
    tester,
  ) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(_uygulama());
    for (final metin in [
      'Ara sınav 3. haftada',
      'Çalışma sorularını çöz',
      'Ders örneklerini incele',
    ]) {
      await tester.enterText(find.byType(TextField), metin);
      await tester.tap(find.text('Kaydet'));
      await tester.pump();
    }
    expect(find.byType(Card), findsNWidgets(3));
    tester.view.viewInsets = const FakeViewPadding(bottom: 1200);
    await tester.pump();

    final govde = find.byType(SingleChildScrollView);
    expect(tester.takeException(), isNull);
    expect(tester.getSize(govde).height, 344);
    final kaydirma = tester.state<ScrollableState>(
      find.byType(Scrollable).first,
    );
    expect(kaydirma.position.maxScrollExtent, greaterThan(0));
  });

  testWidgets('klavye açılınca kaydırmasız Column alttan taşar', (
    tester,
  ) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [for (var i = 0; i < 6; i++) const SizedBox(height: 100)],
          ),
        ),
      ),
    );
    tester.view.viewInsets = const FakeViewPadding(bottom: 1200);
    await tester.pump();

    final ilkSatir = tester.takeException().toString().split('\n').first;
    expect(ilkSatir, contains('overflowed'));
    expect(ilkSatir, contains('on the bottom'));
    expect(
      ilkSatir,
      contains('A RenderFlex overflowed by 200 pixels on the bottom.'),
    );
  });
}
