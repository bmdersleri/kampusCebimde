import '../model/model.dart';

/// Bölüm 5–10 ekranlarının ve sahte kaynağın kullandığı örnek katalog.
/// `veri/dersler.json` ile aynı içeriktir.
const List<Ders> ornekDersler = [
  Ders(
    kod: 'BLM301',
    ad: 'Mobil Programlama',
    kredi: 4,
    donem: Donem.guz,
    ogretimUyesi: 'Dr. Öğr. Üyesi A. Yılmaz',
    saatler: [
      DersSaati(gun: Gun.pazartesi, baslangic: 9, sure: 2),
      DersSaati(gun: Gun.persembe, baslangic: 13, sure: 2),
    ],
  ),
  Ders(
    kod: 'BLM303',
    ad: 'Veritabanı Yönetim Sistemleri',
    kredi: 3,
    donem: Donem.guz,
    ogretimUyesi: 'Doç. Dr. B. Kaya',
    saatler: [DersSaati(gun: Gun.sali, baslangic: 9, sure: 3)],
  ),
  Ders(
    kod: 'BLM305',
    ad: 'İşletim Sistemleri',
    kredi: 4,
    donem: Donem.guz,
    saatler: [
      DersSaati(gun: Gun.carsamba, baslangic: 9, sure: 2),
      DersSaati(gun: Gun.cuma, baslangic: 9, sure: 2),
    ],
  ),
  Ders(
    kod: 'BLM307',
    ad: 'Algoritma Analizi',
    kredi: 3,
    donem: Donem.guz,
    ogretimUyesi: 'Prof. Dr. C. Demir',
    saatler: [DersSaati(gun: Gun.pazartesi, baslangic: 13, sure: 3)],
  ),
  Ders(
    kod: 'BLM309',
    ad: 'Bilgisayar Ağları',
    kredi: 3,
    donem: Donem.guz,
    ogretimUyesi: 'Dr. Öğr. Üyesi D. Çelik',
    saatler: [DersSaati(gun: Gun.persembe, baslangic: 9, sure: 3)],
  ),
  Ders(
    kod: 'MAT301',
    ad: 'Sayısal Analiz',
    kredi: 3,
    donem: Donem.guz,
    ogretimUyesi: 'Doç. Dr. E. Aydın',
    saatler: [DersSaati(gun: Gun.cuma, baslangic: 13, sure: 3)],
  ),
  Ders(
    kod: 'BLM302',
    ad: 'Yazılım Mühendisliği',
    kredi: 3,
    donem: Donem.bahar,
    ogretimUyesi: 'Prof. Dr. F. Şahin',
    saatler: [DersSaati(gun: Gun.pazartesi, baslangic: 9, sure: 3)],
  ),
  Ders(
    kod: 'BLM304',
    ad: 'Yapay Zekâ',
    kredi: 4,
    donem: Donem.bahar,
    ogretimUyesi: 'Dr. Öğr. Üyesi G. Arslan',
    saatler: [
      DersSaati(gun: Gun.sali, baslangic: 13, sure: 2),
      DersSaati(gun: Gun.persembe, baslangic: 9, sure: 2),
    ],
  ),
  Ders(
    kod: 'BLM306',
    ad: 'Bilgisayar Mimarisi',
    kredi: 3,
    donem: Donem.bahar,
    ogretimUyesi: 'Doç. Dr. H. Koç',
    saatler: [DersSaati(gun: Gun.carsamba, baslangic: 13, sure: 3)],
  ),
  Ders(
    kod: 'BLM308',
    ad: 'Web Programlama',
    kredi: 4,
    donem: Donem.bahar,
    ogretimUyesi: 'Dr. Öğr. Üyesi A. Yılmaz',
    saatler: [
      DersSaati(gun: Gun.pazartesi, baslangic: 13, sure: 2),
      DersSaati(gun: Gun.cuma, baslangic: 9, sure: 2),
    ],
  ),
  Ders(
    kod: 'BLM310',
    ad: 'Veri Madenciliği',
    kredi: 3,
    donem: Donem.bahar,
    ogretimUyesi: 'Prof. Dr. İ. Özdemir',
    saatler: [DersSaati(gun: Gun.persembe, baslangic: 13, sure: 3)],
  ),
  Ders(
    kod: 'MUH302',
    ad: 'Mühendislik Etiği',
    kredi: 2,
    donem: Donem.bahar,
    saatler: [DersSaati(gun: Gun.cuma, baslangic: 13, sure: 2)],
  ),
];

/// `veri/duyurular.json` ile aynı içeriktir (`DateTime` const olamaz).
final List<Duyuru> ornekDuyurular = [
  DersDuyurusu(
    baslik: 'Mobil Programlama dönem projesi teslimi',
    metin: 'Dönem projesinin son raporu 15 Ocak 2027 gününe kadar ders sayfasına yüklenmelidir. Rapor, uygulamanın alan modelini ve ekran akışını içermelidir.',
    tarih: DateTime(2027, 1, 4),
    dersKodu: 'BLM301',
  ),
  SinavDuyurusu(
    baslik: 'Mobil Programlama dönem sonu sınavı',
    metin: 'Sınav kapalı kitap uygulanacaktır. Öğrenciler kimlik belgeleriyle birlikte sınavdan on beş dakika önce salonda bulunmalıdır.',
    tarih: DateTime(2027, 1, 11),
    dersKodu: 'BLM301',
    salon: 'D-104',
  ),
  SinavDuyurusu(
    baslik: 'Veritabanı Yönetim Sistemleri dönem sonu sınavı',
    metin: 'Sınav; ilişkisel cebir, normalleştirme ve SQL sorgularını kapsamaktadır. Hesap makinesi kullanılabilir.',
    tarih: DateTime(2027, 1, 13),
    dersKodu: 'BLM303',
    salon: 'D-201',
  ),
  GenelDuyuru(
    baslik: 'Bahar dönemi ders ekleme-bırakma haftası',
    metin: 'Ders ekleme ve bırakma işlemleri 15–19 Şubat 2027 tarihleri arasında öğrenci bilgi sisteminden yapılacaktır. Danışman onayı olmayan işlemler geçersiz sayılır.',
    tarih: DateTime(2027, 2, 10),
  ),
  DersDuyurusu(
    baslik: 'Yazılım Mühendisliği vaka çalışması',
    metin: 'Vaka çalışması grupları ilan edilmiştir. Grup değişikliği talepleri yalnızca ders sorumlusuna yazılı olarak iletilir.',
    tarih: DateTime(2027, 3, 17),
    dersKodu: 'BLM302',
  ),
  GenelDuyuru(
    baslik: 'Kütüphane çalışma saatleri',
    metin: 'Sınav dönemi boyunca merkez kütüphane hafta içi 08:00–23:00 saatleri arasında açık kalacaktır.',
    tarih: DateTime(2027, 5, 24),
  ),
];
