# Kampüs Cebimde

*Flutter ile Mobil Uygulama Geliştirme* kitabının ortak uygulaması. Öğrenci
ders kataloğunda ders arar, ders ayrıntısını, haftalık programını,
duyuruları ve kendi ders notlarını görür. Uygulama kitap boyunca bölüm bölüm
büyür.

## Kitapla ilişkisi

Kitaptaki Dart ve YAML kod blokları bu depodan alıntıdır. Her bölümün sonundaki
durum bir git etiketiyle saklanır: `bolum-01`, `bolum-02` … Bir bölümün kodunu
görmek için ilgili etiketi açın:

```bash
git checkout bolum-01
```

## Çalıştırma

Flutter 3.50.3 gerekir. Bağlı bir emülatör ya da telefonla (testler: `flutter test`):

```bash
flutter pub get
flutter run
```

## Sürüm derlemesi

Anahtar deposunu proje dışında tutun. `android/key.properties.ornek` dosyasını
`android/key.properties` adıyla kopyalayıp kendi değerlerinizle doldurun.
Anahtar deposunu ve doldurulmuş dosyayı Git'e eklemeyin.
Özellik dosyası yoksa paket hata ayıklama anahtarıyla imzalanır ve dağıtılamaz.
İmzayı doğrulama ve telefona kurulum için kitabın 14. bölümüne bakın.

```bash
flutter build apk --release
flutter build appbundle
```
