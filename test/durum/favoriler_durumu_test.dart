import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';

void main() {
  test('başlangıçta favori yoktur', () {
    final durum = FavorilerDurumu();
    expect(durum.kodlar, isEmpty);
    expect(durum.favoriMi('BLM301'), isFalse);
  });

  test('degistir ekler, ikinci degistir çıkarır', () {
    final durum = FavorilerDurumu();
    durum.degistir('BLM301');
    expect(durum.favoriMi('BLM301'), isTrue);
    expect(durum.kodlar, {'BLM301'});
    durum.degistir('BLM301');
    expect(durum.favoriMi('BLM301'), isFalse);
    expect(durum.kodlar, isEmpty);
  });

  test('her degistir dinleyiciyi tam bir kez çağırır', () {
    final durum = FavorilerDurumu();
    var bildirim = 0;
    durum.addListener(() => bildirim++);
    durum.degistir('BLM301');
    expect(bildirim, 1);
    durum.degistir('BLM303');
    expect(bildirim, 2);
    durum.degistir('BLM301');
    expect(bildirim, 3);
  });

  test('kodlar dışarıdan değiştirilemez', () {
    final durum = FavorilerDurumu()..degistir('BLM301');
    expect(() => durum.kodlar.add('BLM303'), throwsUnsupportedError);
    expect(durum.favoriMi('BLM303'), isFalse);
  });
}
