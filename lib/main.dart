import 'package:grandpa_launcher/data_sources/app_repository.dart';
import 'package:grandpa_launcher/data_sources/contact_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'generated/l10n.dart';
import 'providers/app_provider.dart';
import 'providers/contact_provider.dart';
import 'providers/settings_provider.dart';
import 'ui/pages/home_page/home_page.dart';
import 'ui/router.dart';
import 'ui/theme.dart';

void main() => runApp(const MyApp());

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
      child: MaterialApp(
        title: 'Grandpa Launcher',
        home: const DefaultTabController(length: 2, child: HomePage()),
        onGenerateRoute: generateRoute,
        localizationsDelegates: const [
          S.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        localeListResolutionCallback: resolveLocale,
        theme: tealTheme,
        darkTheme: darkTheme,
      ),
    );
  }
}
