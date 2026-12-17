import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/bilesenler/favori_dugmesi.dart';
import 'package:kampus_cebimde/durum/favoriler_durumu.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../yardimcilar/bellek_depolari.dart';

Widget _uygulama() {
  return ChangeNotifierProvider<FavorilerDurumu>(
    create: (_) => FavorilerDurumu(BellekFavoriDeposu()),
    child: const MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            FavoriDugmesi(key: ValueKey('ilk'), kod: 'BLM301'),
            FavoriDugmesi(key: ValueKey('ikinci'), kod: 'BLM301'),
            FavoriDugmesi(key: ValueKey('diger'), kod: 'BLM303'),
          ],
        ),
      ),
    ),
  );
}

Finder _simge(String anahtar, IconData simge) => find.descendant(
  of: find.byKey(ValueKey(anahtar)),
  matching: find.byIcon(simge),
);

void main() {
  testWidgets('aynı kodlu iki düğme aynı favori bilgisini gösterir', (
    tester,
  ) async {
    await tester.pumpWidget(_uygulama());
    expect(find.byIcon(Icons.star_border), findsNWidgets(3));
    expect(find.byTooltip('Favorilere ekle'), findsNWidgets(3));

    await tester.tap(find.byKey(const ValueKey('ilk')));
    await tester.pump();
    expect(_simge('ilk', Icons.star), findsOneWidget);
    expect(_simge('ikinci', Icons.star), findsOneWidget);
    expect(_simge('diger', Icons.star_border), findsOneWidget);
    expect(find.byTooltip('Favorilerden çıkar'), findsNWidgets(2));
    expect(find.byTooltip('Favorilere ekle'), findsOneWidget);
  });

  testWidgets('ikinci düğmeye dokunmak favoriyi iki düğmeden de kaldırır', (
    tester,
  ) async {
    await tester.pumpWidget(_uygulama());
    await tester.tap(find.byKey(const ValueKey('ilk')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('ikinci')));
    await tester.pump();
    expect(find.byIcon(Icons.star), findsNothing);
    expect(find.byTooltip('Favorilere ekle'), findsNWidgets(3));
  });
}
