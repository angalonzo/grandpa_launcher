import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/keys.dart';

/// How favourite apps and contacts are shown on the home screen.
enum FavLayout { list, grid }

/// The person the SOS button calls.
@immutable
class EmergencyContact {
  const EmergencyContact(this.name, this.number);
  final String name;
  final String number;
}

class SettingsProvider extends ChangeNotifier {
  SettingsProvider() {
    _load();
  }

  bool _isLoaded = false;
  bool _isOnboardingDone = false;
  FavLayout _favLayout = FavLayout.list;
  EmergencyContact? _emergencyContact;

  bool get isLoaded => _isLoaded;
  bool get isOnboardingDone => _isOnboardingDone;
  FavLayout get favLayout => _favLayout;
  EmergencyContact? get emergencyContact => _emergencyContact;

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    _isOnboardingDone = prefs.getBool(keyOnboardingDone) ?? false;
    _favLayout = prefs.getString(keyFavLayout) == FavLayout.grid.name
        ? FavLayout.grid
        : FavLayout.list;
    final number = prefs.getString(keyEmergencyNumber);
    if (number != null && number.isNotEmpty) {
      _emergencyContact = EmergencyContact(
        prefs.getString(keyEmergencyName) ?? number,
        number,
      );
    }
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> setFavLayout(FavLayout layout) async {
    _favLayout = layout;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyFavLayout, layout.name);
  }

  Future<void> setEmergencyContact(EmergencyContact? contact) async {
    _emergencyContact = contact;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    if (contact == null) {
      await prefs.remove(keyEmergencyNumber);
      await prefs.remove(keyEmergencyName);
    } else {
      await prefs.setString(keyEmergencyNumber, contact.number);
      await prefs.setString(keyEmergencyName, contact.name);
    }
  }

  Future<void> setOnboardingDone(bool done) async {
    _isOnboardingDone = done;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(keyOnboardingDone, done);
  }
}
