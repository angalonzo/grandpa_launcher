import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grandpa_launcher/constants/channels.dart';
import 'package:grandpa_launcher/data_sources/app_repository.dart';
import 'package:grandpa_launcher/data_sources/contact_repository.dart';
import 'package:grandpa_launcher/generated/l10n.dart';
import 'package:grandpa_launcher/providers/app_provider.dart';
import 'package:grandpa_launcher/providers/contact_provider.dart';
import 'package:grandpa_launcher/providers/settings_provider.dart';
import 'package:grandpa_launcher/ui/pages/onboarding/onboarding_page.dart';
import 'package:grandpa_launcher/ui/theme.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../test_utils/set_mock_apps.dart';

void mockPlatform() {
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  setMockApps();
  // A brand new install: nothing saved yet.
  SharedPreferences.setMockInitialValues({});
  messenger.setMockMethodCallHandler(const MethodChannel(channelCore), (
    call,
  ) async {
    if (call.method == 'getAppRoles') {
      return {'phone': 'dev.example.phone', 'camera': 'dev.example.cam'};
    }
    return null;
  });
  messenger.setMockMethodCallHandler(
    const MethodChannel(channelContacts),
    (call) async => call.method == 'hasTelephoneFeature' ? true : null,
  );
  messenger.setMockStreamHandler(
    const EventChannel(channelAppChanges),
    MockStreamHandler.inline(onListen: (_, __) {}),
  );
  // Contacts and phone permissions not granted yet.
  messenger.setMockMethodCallHandler(
    const MethodChannel('flutter.baseflow.com/permissions/methods'),
    (call) async => call.method == 'checkPermissionStatus' ? 0 : null,
  );
}

void main() {
  testWidgets('Walks through the welcome assistant', (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    mockPlatform();

    final settings = SettingsProvider();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: settings),
          ChangeNotifierProvider(create: (_) => AppProvider(AppRepository())),
          ChangeNotifierProvider(
            create: (_) => ContactProvider(ContactRepository()),
          ),
        ],
        child: MaterialApp(
          locale: const Locale('es'),
          theme: buildTheme(schemeFrom(null, Brightness.light)),
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          home: const OnboardingPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('¡Hola!'), findsOneWidget);
    await tester.tap(find.text('Empezar'));
    await tester.pumpAndSettle();

    // Apps: the suggested ones are already ticked.
    expect(find.text('¿Qué aplicaciones usas?'), findsOneWidget);
    expect(find.text('Paso 1 de 5'), findsOneWidget);
    final phoneTile = tester.widget<CheckboxListTile>(
      find.widgetWithText(CheckboxListTile, 'Phone'),
    );
    expect(phoneTile.value, isTrue);
    // Also add the calculator.
    await tester.tap(find.text('Calculator'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();

    // Contacts: asks for permission first.
    expect(find.text('¿A quién llamas más?'), findsOneWidget);
    expect(find.text('Conceder permiso'), findsOneWidget);
    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();

    expect(find.text('Contacto de emergencia'), findsOneWidget);
    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();

    expect(find.text('¿Cómo quieres ver tus apps?'), findsOneWidget);
    await tester.tap(find.text('Cuadrícula'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();

    expect(find.text('¡Todo listo!'), findsOneWidget);
    await tester.tap(find.text('Ir al inicio'));
    await tester.pumpAndSettle();

    expect(settings.isOnboardingDone, isTrue);
    expect(settings.favLayout, FavLayout.grid);
    final prefs = await SharedPreferences.getInstance();
    expect(
      prefs.getStringList('key_favourites_apps'),
      containsAll(['dev.example.phone', 'dev.example.cam', 'dev.example.calc']),
    );

    // Dispose the providers so their refresh timers stop.
    await tester.pumpWidget(const SizedBox());
  });
}
