import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/bilesenler/favori_dugmesi.dart';
import 'package:material_ui/material_ui.dart';

Widget _sar(Widget cocuk) {
  return MaterialApp(
    home: Scaffold(body: Center(child: cocuk)),
  );
}

void main() {
  testWidgets('dokunuş yıldızı doldurur, ikinci dokunuş boşaltır', (
    tester,
  ) async {
    await tester.pumpWidget(_sar(const FavoriDugmesi()));
    expect(find.byIcon(Icons.star_border), findsOneWidget);
    expect(find.byTooltip('Favorilere ekle'), findsOneWidget);

    await tester.tap(find.byType(FavoriDugmesi));
    await tester.pump();
    expect(find.byIcon(Icons.star), findsOneWidget);
    expect(find.byTooltip('Favorilerden çıkar'), findsOneWidget);

    await tester.tap(find.byType(FavoriDugmesi));
    await tester.pump();
    expect(find.byIcon(Icons.star_border), findsOneWidget);
    expect(find.byTooltip('Favorilere ekle'), findsOneWidget);
  });

  testWidgets('ebeveyn yeni bir FavoriDugmesi kurunca durum korunur', (
    tester,
  ) async {
    await tester.pumpWidget(_sar(const FavoriDugmesi()));
    final ilkDugme = tester.widget<FavoriDugmesi>(find.byType(FavoriDugmesi));
    final ilkDurum = tester.state(find.byType(FavoriDugmesi));

    await tester.tap(find.byType(FavoriDugmesi));
    await tester.pump();
    expect(find.byIcon(Icons.star), findsOneWidget);

    final yeniDugme = FavoriDugmesi(key: ilkDugme.key);
    await tester.pumpWidget(_sar(yeniDugme));

    final simdikiDugme = tester.widget<FavoriDugmesi>(
      find.byType(FavoriDugmesi),
    );
    expect(simdikiDugme, same(yeniDugme));
    expect(simdikiDugme, isNot(same(ilkDugme)));
    expect(tester.state(find.byType(FavoriDugmesi)), same(ilkDurum));
    expect(find.byIcon(Icons.star), findsOneWidget);
  });
}
