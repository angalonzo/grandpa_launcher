import 'package:flutter_test/flutter_test.dart';
import 'package:grandpa_launcher/data_sources/app_repository.dart';
import '../test_data/fake_apps.dart';
import '../test_utils/set_mock_apps.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(setMockApps);

  test('Loads all apps sorted by name', () async {
    expect(await AppRepository().getAllItems(), fakeAllApps);
  });

  test('Loads fav apps in the order the user chose', () async {
    expect(await AppRepository().getFavItems(), fakeFavApps);
  });

  test('Excludes fav apps that are no longer installed', () async {
    setMockApps(favPackageNames: [...fakeFavPackageNames, 'com.doesntexist']);
    expect(await AppRepository().getFavItems(), fakeFavApps);
  });

  test('Returns no fav apps when none were chosen', () async {
    setMockApps(favPackageNames: []);
    expect(await AppRepository().getFavItems(), isEmpty);
  });
}
