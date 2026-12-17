import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ornekler/json_siniri.dart';

const _dogru = '''
[
  {"kod": "BLM301", "ad": "Mobil Programlama", "kredi": 4, "donem": "guz",
   "saatler": []},
  {"kod": "BLM303", "ad": "Veritabanı Yönetim Sistemleri", "kredi": 3,
   "donem": "guz", "saatler": []}
]
''';

const _metinKredi = '''
[{"kod": "BLM301", "ad": "Mobil Programlama", "kredi": "4", "donem": "guz",
  "saatler": []}]
''';

const _eksikKredi = '''
[{"kod": "BLM301", "ad": "Mobil Programlama", "donem": "guz", "saatler": []}]
''';

void main() {
  test('doğru veride iki yol aynı toplamı verir', () {
    expect(hamToplamKredi(_dogru), 7);
    expect(modelToplamKredi(_dogru), 7);
  });

  test('metin olarak gelen kredi ham yolda TypeError verir', () {
    expect(() => hamToplamKredi(_metinKredi), throwsA(isA<TypeError>()));
    expect(
      () => modelToplamKredi(_metinKredi),
      throwsA(isA<FormatException>()),
    );
  });

  test('eksik kredi alanı ham yolda TypeError verir', () {
    expect(() => hamToplamKredi(_eksikKredi), throwsA(isA<TypeError>()));
    expect(
      () => modelToplamKredi(_eksikKredi),
      throwsA(isA<FormatException>()),
    );
  });

  test('TypeError bir Exception değil, Error türündendir', () {
    Object? yakalanan;
    try {
      hamToplamKredi(_metinKredi);
    } on Exception {
      yakalanan = 'Exception';
    } on Error {
      yakalanan = 'Error';
    }
    expect(yakalanan, 'Error');
  });
}
