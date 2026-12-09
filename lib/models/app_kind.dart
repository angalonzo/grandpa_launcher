import 'package:installed_apps/app_category.dart';

/// What an app is for, used to show a short description under its name.
///
/// The phone's own apps are recognised by the role Android gives them
/// (phone, messages, camera…) so that any brand works; popular apps are
/// recognised by their package name; everything else uses the category the
/// app declares.
class AppKind {
  static const phone = 'phone';
  static const messages = 'messages';
  static const camera = 'camera';
  static const gallery = 'gallery';
  static const contacts = 'contacts';
  static const browser = 'browser';
  static const calendar = 'calendar';
  static const email = 'email';
  static const maps = 'maps';
  static const music = 'music';
  static const calculator = 'calculator';
  static const files = 'files';
  static const clock = 'clock';
  static const settings = 'settings';
  static const whatsapp = 'whatsapp';
  static const videoCall = 'videoCall';
  static const youtube = 'youtube';
  static const facebook = 'facebook';
  static const instagram = 'instagram';
  static const tiktok = 'tiktok';
  static const store = 'store';
  static const game = 'game';
  static const audio = 'audio';
  static const video = 'video';
  static const image = 'image';
  static const social = 'social';
  static const news = 'news';
  static const productivity = 'productivity';

  /// Popular apps that are not part of the phone itself.
  static const knownPackages = <String, String>{
    'com.whatsapp': whatsapp,
    'com.whatsapp.w4b': whatsapp,
    'org.telegram.messenger': messages,
    'com.facebook.orca': messages,
    'com.google.android.apps.messaging': messages,
    'com.google.android.apps.tachyon': videoCall,
    'us.zoom.videomeetings': videoCall,
    'com.skype.raider': videoCall,
    'com.google.android.youtube': youtube,
    'com.netflix.mediaclient': video,
    'com.facebook.katana': facebook,
    'com.facebook.lite': facebook,
    'com.instagram.android': instagram,
    'com.zhiliaoapp.musically': tiktok,
    'com.ss.android.ugc.trill': tiktok,
    'com.spotify.music': music,
    'com.google.android.apps.youtube.music': music,
    'com.google.android.apps.maps': maps,
    'com.waze': maps,
    'com.google.android.gm': email,
    'com.android.chrome': browser,
    'com.android.vending': store,
    'com.google.android.apps.photos': gallery,
    'com.google.android.dialer': phone,
    'com.google.android.contacts': contacts,
    'com.google.android.calendar': calendar,
    'com.google.android.deskclock': clock,
    'com.google.android.calculator': calculator,
  };

  /// Apps placed on the home screen the first time, in this order.
  static const defaultFavourites = [
    phone,
    whatsapp,
    messages,
    camera,
    gallery,
    youtube,
  ];
  static const maxDefaultFavourites = 6;

  /// Returns the kind of [packageName]. [roles] maps a role such as `phone`
  /// to the package that fills it on this phone.
  static String? of(
    String packageName, {
    Map<String, String> roles = const {},
    AppCategory category = AppCategory.undefined,
  }) {
    for (final entry in roles.entries) {
      if (entry.value == packageName) return entry.key;
    }
    final known = knownPackages[packageName];
    if (known != null) return known;
    return switch (category) {
      AppCategory.game => game,
      AppCategory.audio => audio,
      AppCategory.video => video,
      AppCategory.image => image,
      AppCategory.social => social,
      AppCategory.news => news,
      AppCategory.maps => maps,
      AppCategory.productivity => productivity,
      _ => null,
    };
  }
}
