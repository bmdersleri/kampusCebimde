enum Gun {
  pazartesi('Pzt', 'Pazartesi'),
  sali('Sal', 'Salı'),
  carsamba('Çar', 'Çarşamba'),
  persembe('Per', 'Perşembe'),
  cuma('Cum', 'Cuma');

  const Gun(this.kisaAd, this.ad);
  final String kisaAd;
  final String ad;
}

enum Donem {
  guz('Güz'),
  bahar('Bahar');

  const Donem(this.ad);
  final String ad;
}

class DersSaati {
  const DersSaati({
    required this.gun,
    required this.baslangic,
    required this.sure,
  }) : assert(baslangic >= 8, 'baslangic en erken 8 olabilir'),
       assert(sure >= 1, 'sure en az 1 saat olmalı'),
       assert(baslangic + sure <= 18, 'bitis en geç 18 olabilir');

  const DersSaati.ogleden({required Gun gun, int sure = 2})
    : this(gun: gun, baslangic: 13, sure: sure);

  /// Ağdan gelen veride `assert` sürüm derlemesinde çalışmadığı için aralık
  /// kuralı kurucu çağrılmadan önce açıkça denetlenir.
  factory DersSaati.fromJson(Map<String, Object?> json) {
    if (json case {
      'gun': String gunAdi,
      'baslangic': int baslangic,
      'sure': int sure,
    }) {
      final gun = Gun.values.where((g) => g.name == gunAdi).firstOrNull;
      if (gun == null) {
        throw FormatException('Bilinmeyen gün: $gunAdi');
      }
      if (baslangic < 8 || sure < 1 || baslangic + sure > 18) {
        throw FormatException(
          'Ders saati aralık dışı: baslangic=$baslangic, sure=$sure',
        );
      }
      return DersSaati(gun: gun, baslangic: baslangic, sure: sure);
    }
    throw FormatException('Geçersiz ders saati: $json');
  }

  final Gun gun;
  final int baslangic; // tam saat, 8–17
  final int sure; // saat sayısı, ≥ 1

  int get bitis => baslangic + sure;

  String get metin => '${gun.kisaAd} ${_ss(baslangic)}–${_ss(bitis)}';
}

String _ss(int saat) => '${saat.toString().padLeft(2, '0')}:00';
