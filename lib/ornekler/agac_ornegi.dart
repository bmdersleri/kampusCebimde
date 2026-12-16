import 'package:material_ui/material_ui.dart';

// #region agac_ornegi
class AgacOrnegi extends StatelessWidget {
  const AgacOrnegi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Ağaç')),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text('Merhaba, Kampüs!'),
          ),
        ),
      ),
    );
  }
}
// #endregion agac_ornegi
