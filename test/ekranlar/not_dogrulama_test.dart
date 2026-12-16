import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/ekranlar/not_dogrulama.dart';

void main() {
  test('boş ve yalnız boşluk içeren notlar reddedilir', () {
    for (final deger in ['', ' ', null]) {
      expect(notuDogrula(deger), 'Not boş olamaz.');
    }
  });

  test('500 kabul edilir, 501 reddedilir', () {
    expect(notuDogrula('a' * 500), isNull);
    expect(notuDogrula('a' * 501), 'Not en fazla 500 karakter olabilir.');
  });

  test('notun başındaki ve sonundaki boşluklar yok sayılır', () {
    expect(notuDogrula(' Ara sınav 3. haftada '), isNull);
  });
}
