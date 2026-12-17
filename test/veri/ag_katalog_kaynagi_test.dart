import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kampus_cebimde/veri/ag_katalog_kaynagi.dart';
import 'package:kampus_cebimde/veri/kaynak_hatasi.dart';

Matcher _iletili(String ileti) =>
    throwsA(isA<KaynakHatasi>().having((h) => h.ileti, 'ileti', ileti));

AgKatalogKaynagi _metinDonduren(String govde, {int durum = 200}) {
  return AgKatalogKaynagi(
    istemci: MockClient(
      (istek) async => http.Response.bytes(utf8.encode(govde), durum),
    ),
  );
}

void main() {
  // #region sahte_istemci
  test('başarılı yanıttan dersler çözülür', () async {
    final istenen = <Uri>[];
    final kaynak = AgKatalogKaynagi(
      istemci: MockClient((istek) async {
        istenen.add(istek.url);
        final baytlar = File('veri/dersler.json').readAsBytesSync();
        return http.Response.bytes(baytlar, 200);
      }),
    );
    final dersler = await kaynak.dersleriGetir();
    expect(dersler, hasLength(12));
    expect(dersler.first.ad, 'Mobil Programlama');
    expect(dersler[2].ad, 'İşletim Sistemleri');
    expect(
      istenen.single.toString(),
      'https://bmdersleri.github.io/kampusCebimde/veri/dersler.json',
    );
  });

  test('yanıt gecikirse zaman aşımı iletisi verilir', () async {
    final kaynak = AgKatalogKaynagi(
      istemci: MockClient((istek) => Completer<http.Response>().future),
      zamanAsimi: const Duration(milliseconds: 10),
    );
    await expectLater(
      kaynak.dersleriGetir(),
      _iletili('Sunucu zamanında yanıt vermedi.'),
    );
  });
  // #endregion sahte_istemci

  test('başarılı yanıttan duyurular çözülür', () async {
    final kaynak = AgKatalogKaynagi(
      istemci: MockClient((istek) async {
        final baytlar = File('veri/duyurular.json').readAsBytesSync();
        return http.Response.bytes(baytlar, 200);
      }),
    );
    final duyurular = await kaynak.duyurulariGetir();
    expect(duyurular, hasLength(6));
  });

  test('404 yanıtında durum kodlu ileti verilir', () async {
    await expectLater(
      _metinDonduren('Bulunamadı', durum: 404).dersleriGetir(),
      _iletili('Veri alınamadı (HTTP 404).'),
    );
  });

  test('bozuk JSON okunamayan veri sayılır', () async {
    await expectLater(
      _metinDonduren('[{"kod": ').dersleriGetir(),
      _iletili('Sunucudan gelen veri okunamadı.'),
    );
  });

  test('eksik alanlı kayıt okunamayan veri sayılır', () async {
    await expectLater(
      _metinDonduren('[{"kod": "BLM301"}]').dersleriGetir(),
      _iletili('Sunucudan gelen veri okunamadı.'),
    );
  });

  test('liste olmayan JSON okunamayan veri sayılır', () async {
    await expectLater(
      _metinDonduren('{"dersler": []}').dersleriGetir(),
      _iletili('Sunucudan gelen veri okunamadı.'),
    );
  });

  test('bağlantı kurulamazsa bağlantı iletisi verilir', () async {
    final kaynak = AgKatalogKaynagi(
      istemci: MockClient(
        (istek) async => throw http.ClientException('Bağlantı yok', istek.url),
      ),
    );
    await expectLater(
      kaynak.dersleriGetir(),
      _iletili('Sunucuya bağlanılamadı. İnternet bağlantınızı denetleyin.'),
    );
  });

  test(
    'Content-Type verilmeyen Response metni Türkçe karakterde hata verir',
    () {
      expect(() => http.Response('Şş', 200), throwsA(isA<ArgumentError>()));
      final yanit = http.Response.bytes(
        File('veri/dersler.json').readAsBytesSync(),
        200,
      );
      expect(yanit.body.contains('İşletim'), isFalse);
    },
  );
}
