import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';

import '../yardimcilar/bellek_depolari.dart';

void main() {
  test('başlangıçta favori yoktur', () {
    final durum = FavorilerDurumu(BellekFavoriDeposu());
    expect(durum.kodlar, isEmpty);
    expect(durum.favoriMi('BLM301'), isFalse);
  });

  test('yukle depodaki kümeyi okur ve dinleyiciyi bir kez uyarır', () async {
    final durum = FavorilerDurumu(BellekFavoriDeposu({'BLM301', 'BLM305'}));
    var bildirim = 0;
    durum.addListener(() => bildirim++);
    await durum.yukle();
    expect(durum.kodlar, {'BLM301', 'BLM305'});
    expect(durum.favoriMi('BLM305'), isTrue);
    expect(bildirim, 1);
  });

  test('degistir ekler, ikinci degistir çıkarır', () async {
    final durum = FavorilerDurumu(BellekFavoriDeposu());
    await durum.degistir('BLM301');
    expect(durum.favoriMi('BLM301'), isTrue);
    expect(durum.kodlar, {'BLM301'});
    await durum.degistir('BLM301');
    expect(durum.favoriMi('BLM301'), isFalse);
    expect(durum.kodlar, isEmpty);
  });

  test('degistir kümeyi depoya yazar', () async {
    final depo = BellekFavoriDeposu();
    final durum = FavorilerDurumu(depo);
    await durum.degistir('BLM301');
    await durum.degistir('BLM303');
    expect(depo.kayitli, {'BLM301', 'BLM303'});
    await durum.degistir('BLM301');
    expect(depo.kayitli, {'BLM303'});
  });

  test('her degistir dinleyiciyi tam bir kez çağırır', () async {
    final durum = FavorilerDurumu(BellekFavoriDeposu());
    var bildirim = 0;
    durum.addListener(() => bildirim++);
    await durum.degistir('BLM301');
    expect(bildirim, 1);
    await durum.degistir('BLM303');
    expect(bildirim, 2);
    await durum.degistir('BLM301');
    expect(bildirim, 3);
  });

  test('kodlar dışarıdan değiştirilemez', () {
    final durum = FavorilerDurumu(BellekFavoriDeposu())..degistir('BLM301');
    expect(() => durum.kodlar.add('BLM303'), throwsUnsupportedError);
    expect(durum.favoriMi('BLM303'), isFalse);
  });
}
