import 'ders.dart';
import 'takvim.dart';

extension DersListesi on List<Ders> {
  /// O gün dersi olanlar, dersin o günkü en erken başlangıç saatine göre
  /// artan; eşitlikte alıcıdaki sıra korunur. Alıcı değişmez.
  List<Ders> gunun(Gun gun) {
    final girdiler = <(int, int, Ders)>[];
    for (var i = 0; i < length; i++) {
      final ders = this[i];
      final saatler = ders.saatler.where((s) => s.gun == gun);
      if (saatler.isEmpty) continue;
      final erken = saatler
          .map((s) => s.baslangic)
          .reduce((a, b) => a < b ? a : b);
      girdiler.add((erken, i, ders));
    }
    girdiler.sort((a, b) {
      final fark = a.$1.compareTo(b.$1);
      return fark != 0 ? fark : a.$2.compareTo(b.$2);
    });
    return [for (final g in girdiler) g.$3];
  }

  List<Ders> donemin(Donem donem) => where((d) => d.donem == donem).toList();

  int get toplamKredi => fold(0, (toplam, d) => toplam + d.kredi);

  ({int dersSayisi, int toplamKredi}) get ozet =>
      (dersSayisi: length, toplamKredi: toplamKredi);
}
