import 'tarihli.dart';

class DersNotu with Tarihli {
  const DersNotu({
    this.id,
    required this.dersKodu,
    required this.metin,
    required this.tarih,
  });

  final int? id; // SQLite'a yazılana kadar null
  final String dersKodu;
  final String metin;
  @override
  final DateTime tarih;
}
