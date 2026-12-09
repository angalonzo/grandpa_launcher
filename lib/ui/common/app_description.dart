import '../../generated/l10n.dart';
import '../../models/app_kind.dart';
import '../../models/item.dart';

/// A short sentence that says what an app is for, or null when unknown.
String? describeApp(S s, Item app) {
  return switch (app.kind) {
    AppKind.phone => s.descPhone,
    AppKind.messages => s.descMessages,
    AppKind.camera => s.descCamera,
    AppKind.gallery => s.descGallery,
    AppKind.contacts => s.descContacts,
    AppKind.browser => s.descBrowser,
    AppKind.calendar => s.descCalendar,
    AppKind.email => s.descEmail,
    AppKind.maps => s.descMaps,
    AppKind.music => s.descMusic,
    AppKind.calculator => s.descCalculator,
    AppKind.files => s.descFiles,
    AppKind.clock => s.descClock,
    AppKind.settings => s.descSettings,
    AppKind.whatsapp => s.descWhatsapp,
    AppKind.videoCall => s.descVideoCall,
    AppKind.youtube => s.descYoutube,
    AppKind.facebook => s.descFacebook,
    AppKind.instagram => s.descInstagram,
    AppKind.tiktok => s.descTiktok,
    AppKind.store => s.descStore,
    AppKind.game => s.descGame,
    AppKind.audio => s.descAudio,
    AppKind.video => s.descVideo,
    AppKind.image => s.descImage,
    AppKind.social => s.descSocial,
    AppKind.news => s.descNews,
    AppKind.productivity => s.descProductivity,
    _ => null,
  };
}
