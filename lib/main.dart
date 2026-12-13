import 'package:grandpa_launcher/data_sources/app_repository.dart';
import 'package:grandpa_launcher/data_sources/contact_repository.dart';
import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'generated/l10n.dart';
import 'providers/app_provider.dart';
import 'providers/contact_provider.dart';
import 'providers/settings_provider.dart';
import 'ui/pages/home_page/home_page.dart';
import 'ui/pages/onboarding/onboarding_page.dart';
import 'ui/router.dart';
import 'ui/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  runApp(const MyApp());
}

/// Spanish is used when none of the phone's languages is translated.
const fallbackLocale = Locale('es');

/// Picks the first of the phone's languages that the app is translated to,
/// matching by language only (Spanish from Mexico uses the Spanish text).
Locale resolveLocale(List<Locale>? deviceLocales, Iterable<Locale> supported) {
  for (final deviceLocale in deviceLocales ?? const <Locale>[]) {
    for (final locale in supported) {
      if (locale.languageCode == deviceLocale.languageCode &&
          locale.countryCode == deviceLocale.countryCode) {
        return locale;
      }
    }
    for (final locale in supported) {
      if (locale.languageCode == deviceLocale.languageCode &&
          (locale.countryCode == null || locale.countryCode!.isEmpty)) {
        return locale;
      }
    }
  }
  return fallbackLocale;
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AppProvider>(
          create: (_) => AppProvider(AppRepository()),
        ),
        ChangeNotifierProvider<SettingsProvider>(
          create: (_) => SettingsProvider(),
        ),
        ChangeNotifierProvider<ContactProvider>(
          create: (_) => ContactProvider(ContactRepository()),
        ),
      ],
      child: DynamicColorBuilder(
        // Colours come from the phone's wallpaper (Android 12+).
        builder: (lightDynamic, darkDynamic) => MaterialApp(
          title: 'Grandpa Launcher',
          home: const StartScreen(),
          onGenerateRoute: generateRoute,
          localizationsDelegates: const [
            S.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          localeListResolutionCallback: resolveLocale,
          theme: buildTheme(
            schemeFrom(lightDynamic?.primary, Brightness.light),
          ),
          darkTheme: buildTheme(
            schemeFrom(darkDynamic?.primary, Brightness.dark),
          ),
        ),
      ),
    );
  }
}

/// Shows the welcome assistant the first time, then the home screen.
class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    if (!settings.isLoaded) {
      return const Scaffold(body: SizedBox.shrink());
    }
    if (!settings.isOnboardingDone) return const OnboardingPage();
    return const DefaultTabController(length: 2, child: HomePage());
  }
}
