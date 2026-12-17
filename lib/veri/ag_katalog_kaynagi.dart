import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/model.dart';
import 'katalog_kaynagi.dart';
import 'kaynak_hatasi.dart';

const String varsayilanTabanAdres =
    'https://bmdersleri.github.io/kampusCebimde/veri/';

class AgKatalogKaynagi implements KatalogKaynagi {
  // #region istek_gonder
  AgKatalogKaynagi({
    http.Client? istemci,
    this.tabanAdres = varsayilanTabanAdres,
    this.zamanAsimi = const Duration(seconds: 10),
  }) : _istemci = istemci ?? http.Client();

  final http.Client _istemci;
  final String tabanAdres;
  final Duration zamanAsimi;

  Future<List<Object?>> _listeIste(String dosya) async {
    final adres = Uri.parse(tabanAdres).resolve(dosya);
    final yanit = await _istemci.get(adres).timeout(zamanAsimi);
    if (yanit.statusCode != 200) {
      throw KaynakHatasi('Veri alınamadı (HTTP ${yanit.statusCode}).');
    }
    final veri = jsonDecode(utf8.decode(yanit.bodyBytes));
    if (veri is! List<Object?>) {
      throw const FormatException('JSON listesi bekleniyordu.');
    }
    return veri;
  }
  // #endregion istek_gonder

  // #region dersleri_getir
  @override
  Future<List<Ders>> dersleriGetir() => _hatalariCevir(() async {
    final kayitlar = await _listeIste('dersler.json');
    return [
      for (final oge in kayitlar)
        switch (oge) {
          Map<String, Object?> kayit => Ders.fromJson(kayit),
          _ => throw FormatException('Geçersiz ders kaydı: $oge'),
        },
    ];
  });
  // #endregion dersleri_getir

  @override
  Future<List<Duyuru>> duyurulariGetir() => _hatalariCevir(() async {
    final kayitlar = await _listeIste('duyurular.json');
    return [
      for (final oge in kayitlar)
        switch (oge) {
          Map<String, Object?> kayit => Duyuru.fromJson(kayit),
          _ => throw FormatException('Geçersiz duyuru kaydı: $oge'),
        },
    ];
  });

  // #region hata_cevirisi
  Future<T> _hatalariCevir<T>(Future<T> Function() islem) async {
    try {
      return await islem();
    } on TimeoutException {
      throw const KaynakHatasi('Sunucu zamanında yanıt vermedi.');
    } on http.ClientException {
      throw const KaynakHatasi(
        'Sunucuya bağlanılamadı. İnternet bağlantınızı denetleyin.',
      );
    } on FormatException {
      throw const KaynakHatasi('Sunucudan gelen veri okunamadı.');
    }
  }
  // #endregion hata_cevirisi
}
