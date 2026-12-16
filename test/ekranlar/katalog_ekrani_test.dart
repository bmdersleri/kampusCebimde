import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ekranlar/katalog_ekrani.dart';
import 'package:kampus_cebimde/model/model.dart';
import 'package:kampus_cebimde/veri/katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/sahte_katalog_kaynagi.dart';
import 'package:material_ui/material_ui.dart';

class _HataliKaynak implements KatalogKaynagi {
  @override
  Future<List<Ders>> dersleriGetir() =>
      Future.error(Exception('Kaynağa ulaşılamadı.'));

  @override
  Future<List<Duyuru>> duyurulariGetir() =>
      Future.error(Exception('Kaynağa ulaşılamadı.'));
}

void main() {
  testWidgets('önce gösterge, 300 ms sonra ders kartları', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: KatalogEkrani(kaynak: SahteKatalogKaynagi())),
    );
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Mobil Programlama'), findsNothing);

    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('Mobil Programlama'), findsOneWidget);
    expect(find.text('BLM301 · 4 kredi'), findsOneWidget);
  });

  testWidgets('kaynak hata verirse hata metni görünür', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: KatalogEkrani(kaynak: _HataliKaynak())),
    );
    await tester.pump();
    expect(find.text('Katalog yüklenemedi.'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });
}
