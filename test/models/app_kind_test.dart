import 'package:flutter_test/flutter_test.dart';
import 'package:grandpa_launcher/models/app_kind.dart';
import 'package:installed_apps/app_category.dart';

void main() {
  test('A role chosen by the phone wins over everything else', () {
    expect(
      AppKind.of(
        'com.sec.android.app.camera',
        roles: {'camera': 'com.sec.android.app.camera'},
      ),
      AppKind.camera,
    );
  });

  test('Recognises popular apps by package name', () {
    expect(AppKind.of('com.whatsapp'), AppKind.whatsapp);
    expect(AppKind.of('com.google.android.youtube'), AppKind.youtube);
  });

  test('Falls back to the category the app declares', () {
    expect(
      AppKind.of('dev.example.puzzle', category: AppCategory.game),
      AppKind.game,
    );
  });

  test('Returns null for unknown apps', () {
    expect(AppKind.of('dev.example.unknown'), isNull);
  });
}
