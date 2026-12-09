import 'package:grandpa_launcher/models/item.dart';

const fakeAllApps = [
  Item('dev.example.calc', 'Calculator', null),
  Item('dev.example.calendar', 'Calendar', null),
  Item('dev.example.cam', 'Camera', null),
  Item('dev.example.clock', 'Clock', null),
  Item('dev.example.contacts', 'Contacts', null),
  Item('dev.example.email', 'E-mail', null),
  Item('dev.example.files', 'Files', null),
  Item('dev.example.gallery', 'Gallery', null),
  Item('dev.example.messages', 'Messages', null),
  Item('dev.example.music', 'Music Player', null),
  Item('dev.example.phone', 'Phone', null),
  Item('dev.example.settings', 'Settings', null),
  Item('dev.example.video', 'Video Player', null),
];

const fakeFavPackageNames = [
  'dev.example.phone',
  'dev.example.cam',
  'dev.example.gallery',
  'dev.example.files',
];

List<Item> get fakeFavApps => [
  for (final packageName in fakeFavPackageNames)
    fakeAllApps.firstWhere((item) => item.id == packageName),
];

/// Installed apps as the `installed_apps` plugin returns them, unsorted.
List<Map<String, Object>> get fakeInstalledApps => [
  for (final app in fakeAllApps.reversed)
    {
      'name': app.name,
      'package_name': app.id,
      'version_name': '1.0',
      'version_code': 1,
      'installed_timestamp': 0,
      'is_system_app': false,
      'is_launchable_app': true,
    },
];
