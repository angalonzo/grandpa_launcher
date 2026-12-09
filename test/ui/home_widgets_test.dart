import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grandpa_launcher/data_sources/contact_repository.dart';
import 'package:grandpa_launcher/generated/l10n.dart';
import 'package:grandpa_launcher/models/app_kind.dart';
import 'package:grandpa_launcher/models/item.dart';
import 'package:grandpa_launcher/providers/contact_provider.dart';
import 'package:grandpa_launcher/providers/settings_provider.dart';
import 'package:grandpa_launcher/ui/pages/home_page/fav_grid_view.dart';
import 'package:grandpa_launcher/ui/pages/sos/sos_button.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget wrap(Widget child, SettingsProvider settings) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: settings),
      ChangeNotifierProvider(
        create: (_) => ContactProvider(ContactRepository()),
        lazy: true,
      ),
    ],
    child: MaterialApp(
      locale: const Locale('es'),
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      home: Scaffold(body: Column(children: [child])),
    ),
  );
}

void main() {
  testWidgets('List shows each app with what it is for', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsProvider();
    await tester.pumpWidget(
      wrap(
        FavItemsView(const [
          Item('com.whatsapp', 'WhatsApp', null, kind: AppKind.whatsapp),
        ], (_) {}),
        settings,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('WhatsApp'), findsOneWidget);
    expect(find.text('Mensajes y videollamadas'), findsOneWidget);
  });

  testWidgets('Grid layout hides descriptions', (tester) async {
    SharedPreferences.setMockInitialValues({'flutter.key_fav_layout': 'grid'});
    final settings = SettingsProvider();
    await tester.pumpWidget(
      wrap(
        FavItemsView(const [
          Item('com.whatsapp', 'WhatsApp', null, kind: AppKind.whatsapp),
        ], (_) {}),
        settings,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('WhatsApp'), findsOneWidget);
    expect(find.text('Mensajes y videollamadas'), findsNothing);
  });

  testWidgets('SOS asks to choose a contact when none is set', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final settings = SettingsProvider();
    await tester.pumpWidget(
      wrap(const SizedBox(width: 96, height: 56, child: SosButton()), settings),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('SOS'));
    await tester.pumpAndSettle();
    expect(find.text('Falta el contacto SOS'), findsOneWidget);
  });

  testWidgets('SOS asks before calling the emergency contact', (tester) async {
    SharedPreferences.setMockInitialValues({
      'flutter.key_emergency_number': '5551234',
      'flutter.key_emergency_name': 'Ana',
    });
    final settings = SettingsProvider();
    await tester.pumpWidget(
      wrap(const SizedBox(width: 96, height: 56, child: SosButton()), settings),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('SOS'));
    await tester.pumpAndSettle();
    expect(find.text('¿Pedir ayuda?'), findsOneWidget);
    expect(find.text('Llamar a Ana'), findsOneWidget);
    await tester.tap(find.text('Cancelar'));
    await tester.pumpAndSettle();
    expect(find.text('¿Pedir ayuda?'), findsNothing);
  });
}
