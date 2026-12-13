// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Apps`
  String get Apps {
    return Intl.message('Apps', name: 'Apps', desc: '', args: []);
  }

  /// `Contacts`
  String get Contacts {
    return Intl.message('Contacts', name: 'Contacts', desc: '', args: []);
  }

  /// `All Apps`
  String get btnAllApps {
    return Intl.message('All Apps', name: 'btnAllApps', desc: '', args: []);
  }

  /// `All Contacts`
  String get btnAllContacts {
    return Intl.message(
      'All Contacts',
      name: 'btnAllContacts',
      desc: '',
      args: [],
    );
  }

  /// `Add Favourite Apps`
  String get btnAddFavApps {
    return Intl.message(
      'Add Favourite Apps',
      name: 'btnAddFavApps',
      desc: '',
      args: [],
    );
  }

  /// `Add Favourite Contacts`
  String get btnAddFavContacts {
    return Intl.message(
      'Add Favourite Contacts',
      name: 'btnAddFavContacts',
      desc: '',
      args: [],
    );
  }

  /// `Back to Home`
  String get btnBackToHome {
    return Intl.message(
      'Back to Home',
      name: 'btnBackToHome',
      desc: '',
      args: [],
    );
  }

  /// `Grant Permission`
  String get btnGrantPermission {
    return Intl.message(
      'Grant Permission',
      name: 'btnGrantPermission',
      desc: '',
      args: [],
    );
  }

  /// `Set as Default`
  String get btnSetDefaultLauncher {
    return Intl.message(
      'Set as Default',
      name: 'btnSetDefaultLauncher',
      desc: '',
      args: [],
    );
  }

  /// `No data available. Try again in a few seconds.`
  String get msgNoData {
    return Intl.message(
      'No data available. Try again in a few seconds.',
      name: 'msgNoData',
      desc: '',
      args: [],
    );
  }

  /// `You haven't added any favourites`
  String get msgNoFavourites {
    return Intl.message(
      'You haven\'t added any favourites',
      name: 'msgNoFavourites',
      desc: '',
      args: [],
    );
  }

  /// `To add favourite contacts to this screen, allow this app access to your contacts.`
  String get msgNoContactsPermission {
    return Intl.message(
      'To add favourite contacts to this screen, allow this app access to your contacts.',
      name: 'msgNoContactsPermission',
      desc: '',
      args: [],
    );
  }

  /// `To make calling easier, allow this app to start phone calls for you.`
  String get msgNoPhonePermission {
    return Intl.message(
      'To make calling easier, allow this app to start phone calls for you.',
      name: 'msgNoPhonePermission',
      desc: '',
      args: [],
    );
  }

  /// `Open apps and contacts faster by making Grandpa Launcher the home app.`
  String get msgNotDefaultLauncher {
    return Intl.message(
      'Open apps and contacts faster by making Grandpa Launcher the home app.',
      name: 'msgNotDefaultLauncher',
      desc: '',
      args: [],
    );
  }

  /// `Call`
  String get dlgCall {
    return Intl.message('Call', name: 'dlgCall', desc: '', args: []);
  }

  /// `Edit Favourites`
  String get dlgEditTitle {
    return Intl.message(
      'Edit Favourites',
      name: 'dlgEditTitle',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get dlgCancel {
    return Intl.message('Cancel', name: 'dlgCancel', desc: '', args: []);
  }

  /// `Open Settings`
  String get dlgOpenSettings {
    return Intl.message(
      'Open Settings',
      name: 'dlgOpenSettings',
      desc: '',
      args: [],
    );
  }

  /// `Add/Remove Apps`
  String get dlgAppsAddRemove {
    return Intl.message(
      'Add/Remove Apps',
      name: 'dlgAppsAddRemove',
      desc: '',
      args: [],
    );
  }

  /// `Reorder Apps`
  String get dlgAppsReorder {
    return Intl.message(
      'Reorder Apps',
      name: 'dlgAppsReorder',
      desc: '',
      args: [],
    );
  }

  /// `Reload App List`
  String get dlgAppsReload {
    return Intl.message(
      'Reload App List',
      name: 'dlgAppsReload',
      desc: '',
      args: [],
    );
  }

  /// `Add/Remove Contacts`
  String get dlgContactsAddRemove {
    return Intl.message(
      'Add/Remove Contacts',
      name: 'dlgContactsAddRemove',
      desc: '',
      args: [],
    );
  }

  /// `Reorder Contacts`
  String get dlgContactsReorder {
    return Intl.message(
      'Reorder Contacts',
      name: 'dlgContactsReorder',
      desc: '',
      args: [],
    );
  }

  /// `Reload Contacts`
  String get dlgContactsReload {
    return Intl.message(
      'Reload Contacts',
      name: 'dlgContactsReload',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get dlgSettings {
    return Intl.message('Settings', name: 'dlgSettings', desc: '', args: []);
  }

  /// `Settings`
  String get settingsTitle {
    return Intl.message('Settings', name: 'settingsTitle', desc: '', args: []);
  }

  /// `Emergency contact (SOS)`
  String get settingsEmergencyContact {
    return Intl.message(
      'Emergency contact (SOS)',
      name: 'settingsEmergencyContact',
      desc: '',
      args: [],
    );
  }

  /// `Not chosen`
  String get settingsNoEmergencyContact {
    return Intl.message(
      'Not chosen',
      name: 'settingsNoEmergencyContact',
      desc: '',
      args: [],
    );
  }

  /// `Tap to choose who to call`
  String get settingsEmergencyContactHint {
    return Intl.message(
      'Tap to choose who to call',
      name: 'settingsEmergencyContactHint',
      desc: '',
      args: [],
    );
  }

  /// `Remove emergency contact`
  String get settingsRemoveEmergencyContact {
    return Intl.message(
      'Remove emergency contact',
      name: 'settingsRemoveEmergencyContact',
      desc: '',
      args: [],
    );
  }

  /// `Choose SOS contact`
  String get settingsChooseEmergencyContact {
    return Intl.message(
      'Choose SOS contact',
      name: 'settingsChooseEmergencyContact',
      desc: '',
      args: [],
    );
  }

  /// `Show favourites as`
  String get settingsFavLayout {
    return Intl.message(
      'Show favourites as',
      name: 'settingsFavLayout',
      desc: '',
      args: [],
    );
  }

  /// `List`
  String get settingsLayoutList {
    return Intl.message('List', name: 'settingsLayoutList', desc: '', args: []);
  }

  /// `Big icon, name and what it is for`
  String get settingsLayoutListHint {
    return Intl.message(
      'Big icon, name and what it is for',
      name: 'settingsLayoutListHint',
      desc: '',
      args: [],
    );
  }

  /// `Grid`
  String get settingsLayoutGrid {
    return Intl.message('Grid', name: 'settingsLayoutGrid', desc: '', args: []);
  }

  /// `Two big tiles per row`
  String get settingsLayoutGridHint {
    return Intl.message(
      'Two big tiles per row',
      name: 'settingsLayoutGridHint',
      desc: '',
      args: [],
    );
  }

  /// `Ask for help?`
  String get sosTitle {
    return Intl.message('Ask for help?', name: 'sosTitle', desc: '', args: []);
  }

  /// `This will call {name}.`
  String sosMessage(String name) {
    return Intl.message(
      'This will call $name.',
      name: 'sosMessage',
      desc: '',
      args: [name],
    );
  }

  /// `Call {name}`
  String sosCall(String name) {
    return Intl.message('Call $name', name: 'sosCall', desc: '', args: [name]);
  }

  /// `No SOS contact yet`
  String get sosNoContactTitle {
    return Intl.message(
      'No SOS contact yet',
      name: 'sosNoContactTitle',
      desc: '',
      args: [],
    );
  }

  /// `Choose who to call when the SOS button is pressed.`
  String get sosNoContactMessage {
    return Intl.message(
      'Choose who to call when the SOS button is pressed.',
      name: 'sosNoContactMessage',
      desc: '',
      args: [],
    );
  }

  /// `Choose contact`
  String get sosChooseContact {
    return Intl.message(
      'Choose contact',
      name: 'sosChooseContact',
      desc: '',
      args: [],
    );
  }

  /// `Make and answer calls`
  String get descPhone {
    return Intl.message(
      'Make and answer calls',
      name: 'descPhone',
      desc: '',
      args: [],
    );
  }

  /// `Text messages`
  String get descMessages {
    return Intl.message(
      'Text messages',
      name: 'descMessages',
      desc: '',
      args: [],
    );
  }

  /// `Take photos and videos`
  String get descCamera {
    return Intl.message(
      'Take photos and videos',
      name: 'descCamera',
      desc: '',
      args: [],
    );
  }

  /// `See your photos`
  String get descGallery {
    return Intl.message(
      'See your photos',
      name: 'descGallery',
      desc: '',
      args: [],
    );
  }

  /// `Your phone book`
  String get descContacts {
    return Intl.message(
      'Your phone book',
      name: 'descContacts',
      desc: '',
      args: [],
    );
  }

  /// `Search the internet`
  String get descBrowser {
    return Intl.message(
      'Search the internet',
      name: 'descBrowser',
      desc: '',
      args: [],
    );
  }

  /// `Appointments and dates`
  String get descCalendar {
    return Intl.message(
      'Appointments and dates',
      name: 'descCalendar',
      desc: '',
      args: [],
    );
  }

  /// `Email`
  String get descEmail {
    return Intl.message('Email', name: 'descEmail', desc: '', args: []);
  }

  /// `Maps and directions`
  String get descMaps {
    return Intl.message(
      'Maps and directions',
      name: 'descMaps',
      desc: '',
      args: [],
    );
  }

  /// `Listen to music`
  String get descMusic {
    return Intl.message(
      'Listen to music',
      name: 'descMusic',
      desc: '',
      args: [],
    );
  }

  /// `Do sums`
  String get descCalculator {
    return Intl.message('Do sums', name: 'descCalculator', desc: '', args: []);
  }

  /// `Your documents and files`
  String get descFiles {
    return Intl.message(
      'Your documents and files',
      name: 'descFiles',
      desc: '',
      args: [],
    );
  }

  /// `Alarms and time`
  String get descClock {
    return Intl.message(
      'Alarms and time',
      name: 'descClock',
      desc: '',
      args: [],
    );
  }

  /// `Phone settings`
  String get descSettings {
    return Intl.message(
      'Phone settings',
      name: 'descSettings',
      desc: '',
      args: [],
    );
  }

  /// `Messages and video calls`
  String get descWhatsapp {
    return Intl.message(
      'Messages and video calls',
      name: 'descWhatsapp',
      desc: '',
      args: [],
    );
  }

  /// `Video calls`
  String get descVideoCall {
    return Intl.message(
      'Video calls',
      name: 'descVideoCall',
      desc: '',
      args: [],
    );
  }

  /// `Watch videos`
  String get descYoutube {
    return Intl.message(
      'Watch videos',
      name: 'descYoutube',
      desc: '',
      args: [],
    );
  }

  /// `News from family and friends`
  String get descFacebook {
    return Intl.message(
      'News from family and friends',
      name: 'descFacebook',
      desc: '',
      args: [],
    );
  }

  /// `Photos from family and friends`
  String get descInstagram {
    return Intl.message(
      'Photos from family and friends',
      name: 'descInstagram',
      desc: '',
      args: [],
    );
  }

  /// `Short videos`
  String get descTiktok {
    return Intl.message('Short videos', name: 'descTiktok', desc: '', args: []);
  }

  /// `Download apps`
  String get descStore {
    return Intl.message('Download apps', name: 'descStore', desc: '', args: []);
  }

  /// `Game`
  String get descGame {
    return Intl.message('Game', name: 'descGame', desc: '', args: []);
  }

  /// `Music and audio`
  String get descAudio {
    return Intl.message(
      'Music and audio',
      name: 'descAudio',
      desc: '',
      args: [],
    );
  }

  /// `Films and videos`
  String get descVideo {
    return Intl.message(
      'Films and videos',
      name: 'descVideo',
      desc: '',
      args: [],
    );
  }

  /// `Photos and pictures`
  String get descImage {
    return Intl.message(
      'Photos and pictures',
      name: 'descImage',
      desc: '',
      args: [],
    );
  }

  /// `Social media`
  String get descSocial {
    return Intl.message('Social media', name: 'descSocial', desc: '', args: []);
  }

  /// `News`
  String get descNews {
    return Intl.message('News', name: 'descNews', desc: '', args: []);
  }

  /// `Tools`
  String get descProductivity {
    return Intl.message('Tools', name: 'descProductivity', desc: '', args: []);
  }

  /// `Step {current} of {total}`
  String obStep(int current, int total) {
    return Intl.message(
      'Step $current of $total',
      name: 'obStep',
      desc: '',
      args: [current, total],
    );
  }

  /// `Skip`
  String get obSkip {
    return Intl.message('Skip', name: 'obSkip', desc: '', args: []);
  }

  /// `Back`
  String get obBack {
    return Intl.message('Back', name: 'obBack', desc: '', args: []);
  }

  /// `Next`
  String get obNext {
    return Intl.message('Next', name: 'obNext', desc: '', args: []);
  }

  /// `Start`
  String get obStart {
    return Intl.message('Start', name: 'obStart', desc: '', args: []);
  }

  /// `Go to home`
  String get obFinish {
    return Intl.message('Go to home', name: 'obFinish', desc: '', args: []);
  }

  /// `Hello!`
  String get obWelcomeTitle {
    return Intl.message('Hello!', name: 'obWelcomeTitle', desc: '', args: []);
  }

  /// `Let's get the phone ready in a few simple steps.`
  String get obWelcomeBody {
    return Intl.message(
      'Let\'s get the phone ready in a few simple steps.',
      name: 'obWelcomeBody',
      desc: '',
      args: [],
    );
  }

  /// `Home screen`
  String get obHomeAppTitle {
    return Intl.message(
      'Home screen',
      name: 'obHomeAppTitle',
      desc: '',
      args: [],
    );
  }

  /// `So the phone always comes back here when you press the home button.`
  String get obHomeAppBody {
    return Intl.message(
      'So the phone always comes back here when you press the home button.',
      name: 'obHomeAppBody',
      desc: '',
      args: [],
    );
  }

  /// `Use Grandpa Launcher`
  String get obHomeAppButton {
    return Intl.message(
      'Use Grandpa Launcher',
      name: 'obHomeAppButton',
      desc: '',
      args: [],
    );
  }

  /// `Done. Grandpa Launcher is now the home screen.`
  String get obHomeAppDone {
    return Intl.message(
      'Done. Grandpa Launcher is now the home screen.',
      name: 'obHomeAppDone',
      desc: '',
      args: [],
    );
  }

  /// `Which apps do you use?`
  String get obAppsTitle {
    return Intl.message(
      'Which apps do you use?',
      name: 'obAppsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Tick the ones you want on the main screen.`
  String get obAppsBody {
    return Intl.message(
      'Tick the ones you want on the main screen.',
      name: 'obAppsBody',
      desc: '',
      args: [],
    );
  }

  /// `Who do you call the most?`
  String get obContactsTitle {
    return Intl.message(
      'Who do you call the most?',
      name: 'obContactsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Tick the people you want one tap away.`
  String get obContactsBody {
    return Intl.message(
      'Tick the people you want one tap away.',
      name: 'obContactsBody',
      desc: '',
      args: [],
    );
  }

  /// `Emergency contact`
  String get obSosTitle {
    return Intl.message(
      'Emergency contact',
      name: 'obSosTitle',
      desc: '',
      args: [],
    );
  }

  /// `The red SOS button will call this person.`
  String get obSosBody {
    return Intl.message(
      'The red SOS button will call this person.',
      name: 'obSosBody',
      desc: '',
      args: [],
    );
  }

  /// `Choose someone else`
  String get obSosOther {
    return Intl.message(
      'Choose someone else',
      name: 'obSosOther',
      desc: '',
      args: [],
    );
  }

  /// `You can choose later in Settings.`
  String get obSosLater {
    return Intl.message(
      'You can choose later in Settings.',
      name: 'obSosLater',
      desc: '',
      args: [],
    );
  }

  /// `How do you want to see your apps?`
  String get obLayoutTitle {
    return Intl.message(
      'How do you want to see your apps?',
      name: 'obLayoutTitle',
      desc: '',
      args: [],
    );
  }

  /// `You can change it any time.`
  String get obLayoutBody {
    return Intl.message(
      'You can change it any time.',
      name: 'obLayoutBody',
      desc: '',
      args: [],
    );
  }

  /// `All set!`
  String get obDoneTitle {
    return Intl.message('All set!', name: 'obDoneTitle', desc: '', args: []);
  }

  /// `To change anything later, tap the settings button at the top right.`
  String get obDoneBody {
    return Intl.message(
      'To change anything later, tap the settings button at the top right.',
      name: 'obDoneBody',
      desc: '',
      args: [],
    );
  }

  /// `Set up the phone again`
  String get settingsRunOnboarding {
    return Intl.message(
      'Set up the phone again',
      name: 'settingsRunOnboarding',
      desc: '',
      args: [],
    );
  }

  /// `Repeat the welcome assistant`
  String get settingsRunOnboardingHint {
    return Intl.message(
      'Repeat the welcome assistant',
      name: 'settingsRunOnboardingHint',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'cs'),
      Locale.fromSubtags(languageCode: 'de'),
      Locale.fromSubtags(languageCode: 'en', countryCode: 'US'),
      Locale.fromSubtags(languageCode: 'es'),
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'hi'),
      Locale.fromSubtags(languageCode: 'it'),
      Locale.fromSubtags(languageCode: 'nl'),
      Locale.fromSubtags(languageCode: 'pl'),
      Locale.fromSubtags(languageCode: 'pt'),
      Locale.fromSubtags(languageCode: 'ru'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
