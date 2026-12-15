import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/model/model.dart';

const _a = Ders(
  kod: 'AAA101',
  ad: 'A',
  kredi: 3,
  donem: Donem.guz,
  saatler: [DersSaati(gun: Gun.pazartesi, baslangic: 13, sure: 2)],
);
const _b = Ders(
  kod: 'BBB102',
  ad: 'B',
  kredi: 4,
  donem: Donem.guz,
  saatler: [
    DersSaati(gun: Gun.pazartesi, baslangic: 9, sure: 2),
    DersSaati(gun: Gun.carsamba, baslangic: 10, sure: 2),
  ],
);
const _c = Ders(
  kod: 'CCC103',
  ad: 'C',
  kredi: 2,
  donem: Donem.bahar,
  saatler: [DersSaati(gun: Gun.sali, baslangic: 9, sure: 1)],
);
const List<Ders> _liste = [_a, _b, _c];

List<String> _kodlar(List<Ders> l) => l.map((d) => d.kod).toList();

void main() {
  group('DersListesi', () {
    test('gunun başlangıç saatine göre sıralar', () {
      expect(_kodlar(_liste.gunun(Gun.pazartesi)), ['BBB102', 'AAA101']);
      expect(_liste.gunun(Gun.cuma), isEmpty);
      expect(_kodlar(_liste.gunun(Gun.carsamba)), ['BBB102']);
    });

    test('aynı günde iki saati olan ders en erken saatine göre sıralanır', () {
      const d = Ders(
        kod: 'DDD104',
        ad: 'D',
        kredi: 1,
        donem: Donem.guz,
        saatler: [
          DersSaati(gun: Gun.sali, baslangic: 15, sure: 1),
          DersSaati(gun: Gun.sali, baslangic: 8, sure: 1),
        ],
      );
      const e = Ders(
        kod: 'EEE105',
        ad: 'E',
        kredi: 1,
        donem: Donem.guz,
        saatler: [DersSaati(gun: Gun.sali, baslangic: 10, sure: 1)],
      );
      expect(_kodlar([e, d].gunun(Gun.sali)), ['DDD104', 'EEE105']);
    });

    test('eşit başlangıçta alıcı sırası korunur', () {
      const x = Ders(
        kod: 'XXX001',
        ad: 'X',
        kredi: 1,
        donem: Donem.guz,
        saatler: [DersSaati(gun: Gun.sali, baslangic: 9, sure: 1)],
      );
      const y = Ders(
        kod: 'YYY002',
        ad: 'Y',
        kredi: 1,
        donem: Donem.guz,
        saatler: [DersSaati(gun: Gun.sali, baslangic: 9, sure: 2)],
      );
      expect(_kodlar([y, x, _c].gunun(Gun.sali)), [
        'YYY002',
        'XXX001',
        'CCC103',
      ]);
      expect(_kodlar([x, y, _c].gunun(Gun.sali)), [
        'XXX001',
        'YYY002',
        'CCC103',
      ]);
    });

    test('const alıcıda istisna atmaz ve alıcıyı değiştirmez', () {
      expect(() => _liste.gunun(Gun.pazartesi), returnsNormally);
      expect(_kodlar(_liste), ['AAA101', 'BBB102', 'CCC103']);
    });

    test('donemin, toplamKredi ve ozet', () {
      expect(_kodlar(_liste.donemin(Donem.guz)), ['AAA101', 'BBB102']);
      expect(_liste.toplamKredi, 9);
      expect(_liste.ozet, (dersSayisi: 3, toplamKredi: 9));
    });

    test('boş listenin özeti sıfırdır', () {
      expect(<Ders>[].ozet, (dersSayisi: 0, toplamKredi: 0));
    });
  });
}
