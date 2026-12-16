import 'package:material_ui/material_ui.dart';

import '../model/duyuru.dart';

// #region duyuru_etiketi
String etiket(Duyuru d) => switch (d) {
  GenelDuyuru() => 'Genel',
  DersDuyurusu(:final dersKodu) => 'Ders · $dersKodu',
  SinavDuyurusu(:final salon) => 'Sınav · $salon',
};

IconData duyuruSimgesi(Duyuru d) => switch (d) {
  GenelDuyuru() => Icons.campaign_outlined,
  DersDuyurusu() => Icons.menu_book_outlined,
  SinavDuyurusu() => Icons.event_note_outlined,
};
// #endregion duyuru_etiketi

// #region duyuru_satiri
class DuyuruSatiri extends StatelessWidget {
  const DuyuruSatiri({super.key, required this.duyuru});

  final Duyuru duyuru;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(duyuruSimgesi(duyuru)),
      title: Text(duyuru.baslik),
      subtitle: Text('${duyuru.tarihMetni} · ${etiket(duyuru)}'),
    );
  }
}
// #endregion duyuru_satiri
