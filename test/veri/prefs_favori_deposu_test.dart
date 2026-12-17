import 'package:flutter_test/flutter_test.dart';
import 'package:kampus_cebimde/veri/favori_deposu.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  setUp(
    () => SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty(),
  );

  test('kayıt yokken okuma boş küme verir', () async {
    expect(await PrefsFavoriDeposu().oku(), isEmpty);
  });

  test('yazılan kümeyi yeni bir depo okur', () async {
    await PrefsFavoriDeposu().yaz({'BLM301', 'BLM305'});
    expect(await PrefsFavoriDeposu().oku(), {'BLM301', 'BLM305'});
  });
}
