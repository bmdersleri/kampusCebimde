import 'tarihli.dart';

sealed class Duyuru with Tarihli {
  const Duyuru({
    required this.baslik,
    required this.metin,
    required this.tarih,
  });

  factory Duyuru.fromJson(Map<String, Object?> json) {
    if (json case {
      'baslik': String baslik,
      'metin': String metin,
      'tarih': String tarihMetni,
    }) {
      final tarih = DateTime.parse(tarihMetni);
      return switch (json) {
        {'tur': 'genel'} => GenelDuyuru(
          baslik: baslik,
          metin: metin,
          tarih: tarih,
        ),
        {'tur': 'ders', 'dersKodu': String dersKodu} => DersDuyurusu(
          baslik: baslik,
          metin: metin,
          tarih: tarih,
          dersKodu: dersKodu,
        ),
        {'tur': 'sinav', 'dersKodu': String dersKodu, 'salon': String salon} =>
          SinavDuyurusu(
            baslik: baslik,
            metin: metin,
            tarih: tarih,
            dersKodu: dersKodu,
            salon: salon,
          ),
        _ => throw FormatException('Geçersiz duyuru kaydı: $json'),
      };
    }
    throw FormatException('Geçersiz duyuru kaydı: $json');
  }

  final String baslik;
  final String metin;
  @override
  final DateTime tarih;
}

final class GenelDuyuru extends Duyuru {
  const GenelDuyuru({
    required super.baslik,
    required super.metin,
    required super.tarih,
  });
}

final class DersDuyurusu extends Duyuru {
  const DersDuyurusu({
    required super.baslik,
    required super.metin,
    required super.tarih,
    required this.dersKodu,
  });

  final String dersKodu;
}

final class SinavDuyurusu extends Duyuru {
  const SinavDuyurusu({
    required super.baslik,
    required super.metin,
    required super.tarih,
    required this.dersKodu,
    required this.salon,
  });

  final String dersKodu;
  final String salon;
}
