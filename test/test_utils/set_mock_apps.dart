import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grandpa_launcher/constants/keys.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../test_data/fake_apps.dart';

/// Mocks the `installed_apps` plugin with [installedApps] and stores
/// [favPackageNames] as the user's favourite apps.
void setMockApps({
  List<String> favPackageNames = fakeFavPackageNames,
  List<Map<String, Object>>? installedApps,
}) {
  SharedPreferences.setMockInitialValues(<String, Object>{
    'flutter.$keyFavApps': favPackageNames,
  });

  const installedAppsChannel = MethodChannel('installed_apps');
  final allApps = installedApps ?? fakeInstalledApps;

  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(installedAppsChannel, (call) async {
        if (call.method == 'getInstalledApps') {
          final packageNames =
              (call.arguments as Map)['package_names'] as List<Object?>?;
          if (packageNames == null) return allApps;
          // The native side returns apps in its own order, not the requested one.
          return allApps.reversed
              .where((app) => packageNames.contains(app['package_name']))
              .toList();
        }
        return null;
      });
}
