import 'takvim.dart';

class Ders {
  const Ders({
    required this.kod,
    required this.ad,
    required this.kredi,
    required this.donem,
    required this.saatler,
    this.ogretimUyesi,
  });

  factory Ders.fromJson(Map<String, Object?> json) {
    if (json case {
      'kod': String kod,
      'ad': String ad,
      'kredi': int kredi,
      'donem': String donemAdi,
      'saatler': List<Object?> ham,
    }) {
      final donem = Donem.values.where((d) => d.name == donemAdi).firstOrNull;
      if (donem == null) {
        throw FormatException('Bilinmeyen dönem: $donemAdi');
      }
      final ogretimUyesi = json['ogretimUyesi'];
      if (ogretimUyesi != null && ogretimUyesi is! String) {
        throw FormatException('Geçersiz ders kaydı: $json');
      }
      final saatler = <DersSaati>[];
      for (final oge in ham) {
        if (oge is! Map<String, Object?>) {
          throw FormatException('Geçersiz ders saati: $oge');
        }
        saatler.add(DersSaati.fromJson(oge));
      }
      return Ders(
        kod: kod,
        ad: ad,
        kredi: kredi,
        donem: donem,
        saatler: List.unmodifiable(saatler),
        ogretimUyesi: ogretimUyesi as String?,
      );
    }
    throw FormatException('Geçersiz ders kaydı: $json');
  }

  final String kod; // üç büyük harf + üç rakam, ör. BLM301 (javaNYP ile aynı)
  final String ad;
  final int kredi;
  final Donem donem;
  final List<DersSaati> saatler;
  final String? ogretimUyesi; // atanmamış olabilir (null güvenliği örneği)
}
