import 'package:material_ui/material_ui.dart';

// #region expanded_flexible
class EsnekOrnegi extends StatelessWidget {
  const EsnekOrnegi({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Row(
          children: [
            Expanded(
              child: SizedBox(
                width: 100,
                height: 40,
                child: ColoredBox(color: Colors.teal),
              ),
            ),
            SizedBox(width: 60, height: 40),
          ],
        ),
        Row(
          children: [
            Flexible(
              child: SizedBox(
                width: 100,
                height: 40,
                child: ColoredBox(color: Colors.orange),
              ),
            ),
            SizedBox(width: 60, height: 40),
          ],
        ),
      ],
    );
  }
}
// #endregion expanded_flexible
