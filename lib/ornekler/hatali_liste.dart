import 'package:material_ui/material_ui.dart';

// #region hatali_liste
class HataliListe extends StatelessWidget {
  const HataliListe({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListView(children: const [Text('Birinci not'), Text('İkinci not')]),
      ],
    );
  }
}
// #endregion hatali_liste

// #region duzeltilmis_liste
class DuzeltilmisListe extends StatelessWidget {
  const DuzeltilmisListe({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            children: const [Text('Birinci not'), Text('İkinci not')],
          ),
        ),
      ],
    );
  }
}
// #endregion duzeltilmis_liste
