import 'package:installed_apps/app_info.dart';
import 'package:installed_apps/installed_apps.dart';
import '../constants/keys.dart';
import '../models/interfaces/data_repository.dart';
import '../models/item.dart';
import '../utils/shared_prefs.dart';

class AppRepository implements DataRepository {
  @override
  Future<List<Item>> getAllItems() async {
    final allApps = await InstalledApps.getInstalledApps(
      excludeSystemApps: false,
      excludeNonLaunchableApps: true,
      withIcon: true,
      detectPlatformType: false,
    );
    return _sortItems(_toItems(allApps));
  }

  @override
  Future<List<Item>> getFavItems() async {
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
    ]);
  }

  @override
  void setFavItems(List<String> favPackages) {
    SharedPrefs().setList(keyFavApps, favPackages);
  }

  List<Item> _toItems(List<AppInfo> apps) => [
    for (final app in apps) Item(app.packageName, app.name, app.icon),
  ];

  // TODO: Sort Apps as per locale and pronounciation
  List<Item> _sortItems(List<Item> apps) {
    apps.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return apps;
  }
}
