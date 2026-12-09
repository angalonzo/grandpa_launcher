import 'package:flutter/services.dart';
import '../constants/channels.dart';

class NativeMethods {
  final platformCore = const MethodChannel(channelCore);
  final platformContacts = const MethodChannel(channelContacts);

  /*
  ** Contacts & Call
  */

  Future<bool> hasTelephoneFeature() async {
    var hasTelephoneFeatureResult = await platformContacts.invokeMethod<bool>(
      'hasTelephoneFeature',
    );
    return hasTelephoneFeatureResult ?? false;
  }

  void launchContactsApp() {
    platformContacts.invokeMethod('launchContactsApp');
  }

  void launchDialerApp(String number) {
    platformContacts.invokeMethod('launchDialerWithNumber', {'number': number});
  }

  void startPhoneCall(String number) {
    platformContacts.invokeMethod('startPhoneCall', {'number': number});
  }

  /*
  ** Core
  */

  Future<bool> canSetDefaultLauncher() async {
    var canSetDefaultLauncherResult = await platformCore.invokeMethod<bool>(
      'canSetDefaultLauncher',
    );
    return canSetDefaultLauncherResult ?? false;
  }

  void setDefaultLauncher() {
    platformCore.invokeMethod('setDefaultLauncher');
  }

  /// Emits the package name of every app that is installed, removed or updated.
  Stream<String?> appChanges() => const EventChannel(
    channelAppChanges,
  ).receiveBroadcastStream().map((event) => event as String?);
}
