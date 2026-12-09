import 'package:installed_apps/app_info.dart';
import 'package:installed_apps/installed_apps.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/keys.dart';
import '../models/app_kind.dart';
import '../models/interfaces/data_repository.dart';
import '../models/item.dart';
import '../utils/native_methods.dart';
import '../utils/shared_prefs.dart';

class AppRepository implements DataRepository {
  AppRepository({NativeMethods? nativeMethods})
    : _native = nativeMethods ?? NativeMethods();

  final NativeMethods _native;
  Map<String, String>? _roles;

  Future<Map<String, String>> _getRoles() async =>
      _roles ??= await _native.getAppRoles();

  /// Forget the cached roles, e.g. after an app was installed or removed.
  void clearCache() => _roles = null;

  @override
  Future<List<Item>> getAllItems() async {
    final allApps = await InstalledApps.getInstalledApps(
      excludeSystemApps: false,
      excludeNonLaunchableApps: true,
      withIcon: true,
      detectPlatformType: false,
    );
    return _sortItems(_toItems(allApps, await _getRoles()));
  }

  @override
  Future<List<Item>> getFavItems() async {
    await _addDefaultFavsOnFirstRun();
    final favPackages = await SharedPrefs().getList(keyFavApps);
    if (favPackages.isEmpty) return [];

    final installed = await InstalledApps.getInstalledApps(
      excludeSystemApps: false,
      excludeNonLaunchableApps: true,
      withIcon: true,
      detectPlatformType: false,
      packageNames: favPackages,
    );
    final byPackage = {for (final app in installed) app.packageName: app};

    // Keep the order the user chose and skip apps that were uninstalled.
    return _toItems([
      for (final packageName in favPackages)
        if (byPackage[packageName] != null) byPackage[packageName]!,
    ], await _getRoles());
  }

  @override
  void setFavItems(List<String> favPackages) {
    SharedPrefs().setList(keyFavApps, favPackages);
  }

  /// The first time the launcher opens, put the phone, WhatsApp, messages,
  /// camera, photos and YouTube on the home screen so it is never empty.
  Future<void> _addDefaultFavsOnFirstRun() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey(keyFavApps)) return;

    final roles = await _getRoles();
    final installed = await InstalledApps.getInstalledApps(
      excludeSystemApps: false,
      excludeNonLaunchableApps: true,
      withIcon: false,
      detectPlatformType: false,
    );
    final kinds = <String, String>{};
    for (final app in installed) {
      final kind = AppKind.of(app.packageName, roles: roles);
      if (kind != null) kinds.putIfAbsent(kind, () => app.packageName);
    }
    // Roles chosen by the phone win over package-name guesses.
    kinds.addAll({
      for (final role in roles.entries)
        if (installed.any((a) => a.packageName == role.value))
          role.key: role.value,
    });

    final defaults = <String>[];
    for (final kind in AppKind.defaultFavourites) {
      final packageName = kinds[kind];
      if (packageName != null && !defaults.contains(packageName)) {
        defaults.add(packageName);
      }
      if (defaults.length == AppKind.maxDefaultFavourites) break;
    }
    await prefs.setStringList(keyFavApps, defaults);
  }

  List<Item> _toItems(List<AppInfo> apps, Map<String, String> roles) => [
    for (final app in apps)
      Item(
        app.packageName,
        app.name,
        app.icon,
        kind: AppKind.of(app.packageName, roles: roles, category: app.category),
      ),
  ];

  // TODO: Sort Apps as per locale and pronounciation
  List<Item> _sortItems(List<Item> apps) {
    apps.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return apps;
  }
}
