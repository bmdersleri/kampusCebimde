@Tags(['golden'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/main.dart';
import 'package:material_ui/material_ui.dart';

import 'golden_yardimcisi.dart';

void main() {
  setUpAll(yaziTipleriniYukle);

  testWidgets('ilk uygulama: sayaç 3 iken Türkçe ekran', (tester) async {
    telefonEkraniAyarla(tester);
    await tester.pumpWidget(const MyApp());

    for (var i = 0; i < 3; i++) {
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
    }
    await tester.pumpAndSettle();

    await expectLater(
      find.byType(MyApp),
      matchesGoldenFile('goldens/ekran_ilk_uygulama.png'),
    );
  });
}
