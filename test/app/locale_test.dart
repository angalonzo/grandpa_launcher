import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grandpa_launcher/generated/l10n.dart';
import 'package:grandpa_launcher/main.dart';

void main() {
  final supported = S.delegate.supportedLocales;

  test('Uses Spanish for Spanish from any country', () {
    expect(
      resolveLocale([const Locale('es', 'MX')], supported),
      const Locale('es'),
    );
  });

  test('Uses the first translated language of the phone', () {
    expect(
      resolveLocale([const Locale('ja'), const Locale('fr', 'CA')], supported),
      const Locale('fr'),
    );
  });

  test('Falls back to Spanish when no language is translated', () {
    expect(resolveLocale([const Locale('ja')], supported), const Locale('es'));
    expect(resolveLocale(null, supported), const Locale('es'));
  });

  test('Keeps an exact country match when one exists', () {
    expect(
      resolveLocale([const Locale('en', 'US')], supported),
      const Locale('en', 'US'),
    );
  });
}
