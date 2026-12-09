import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grandpa_launcher/constants/channels.dart';
import 'package:grandpa_launcher/constants/keys.dart';
import 'package:grandpa_launcher/models/app_kind.dart';
import 'package:shared_preferences/shared_preferences.dart';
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

  group('First run', () {
    setUp(() {
      setMockApps();
      // Nothing saved yet: a brand new install.
      SharedPreferences.setMockInitialValues({});
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(const MethodChannel(channelCore), (
            call,
          ) async {
            if (call.method == 'getAppRoles') {
              return {
                'phone': 'dev.example.phone',
                'messages': 'dev.example.messages',
                'camera': 'dev.example.cam',
                'gallery': 'dev.example.gallery',
                'clock': 'dev.example.clock',
              };
            }
            return null;
          });
    });

    test('Adds phone, messages, camera and photos as favourites', () async {
      final favs = await AppRepository().getFavItems();
      expect(favs.map((app) => app.id), [
        'dev.example.phone',
        'dev.example.messages',
        'dev.example.cam',
        'dev.example.gallery',
      ]);
      expect(favs.first.kind, AppKind.phone);
    });

    test('Does not add them again after the user removed them', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'flutter.$keyFavApps': <String>[],
      });
      expect(await AppRepository().getFavItems(), isEmpty);
    });

    test('Describes apps by the role they fill', () async {
      final all = await AppRepository().getAllItems();
      expect(
        all.firstWhere((a) => a.id == 'dev.example.clock').kind,
        AppKind.clock,
      );
      expect(all.firstWhere((a) => a.id == 'dev.example.calc').kind, isNull);
    });
  });
}
