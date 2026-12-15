import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/model/ders_notu.dart';
import 'package:kampus_cebimde/model/tarihli.dart';

void main() {
  group('DersNotu', () {
    test('id verilmezse null olur', () {
      final n = DersNotu(
        dersKodu: 'BLM301',
        metin: 'Proje teslimi',
        tarih: DateTime(2027, 3, 5),
      );
      expect(n.id, isNull);
      expect(n.dersKodu, 'BLM301');
      expect(n.metin, 'Proje teslimi');
      expect(n.tarihMetni, '05.03.2027');
      expect(n, isA<Tarihli>());
    });

    test('id verilince saklanır', () {
      final n = DersNotu(
        id: 7,
        dersKodu: 'BLM301',
        metin: 'Proje teslimi',
        tarih: DateTime(2027, 3, 5),
      );
      expect(n.id, 7);
    });

    test('iki haneli ay ve gün biçimlenir', () {
      final n = DersNotu(
        dersKodu: 'BLM301',
        metin: 'x',
        tarih: DateTime(2027, 11, 20),
      );
      expect(n.tarihMetni, '20.11.2027');
    });
  });
}
