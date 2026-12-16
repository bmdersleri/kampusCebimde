import 'package:material_ui/material_ui.dart';

// #region kisit_ornegi
class KisitOrnegi extends StatelessWidget {
  const KisitOrnegi({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SizedBox(
        width: 500,
        height: 80,
        child: ColoredBox(color: Colors.teal),
      ),
    );
  }
}
// #endregion kisit_ornegi
