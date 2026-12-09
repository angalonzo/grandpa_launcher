import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grandpa_launcher/constants/keys.dart';
import 'package:grandpa_launcher/data_sources/contact_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../test_data/fake_contacts.dart';

void setMockContacts(List<String> favNumbers) {
  SharedPreferences.setMockInitialValues(<String, Object>{
    'flutter.$keyFavContacts': favNumbers,
  });

  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(const MethodChannel('flutter_contacts'), (
        call,
      ) async {
        if (call.method != 'crud.getAll') return null;
        final filter = (call.arguments as Map)['filter'] as Map?;
        final phone = filter?['phone'] as String?;
        if (phone == null) return fakeDeviceContacts;
        return fakeDeviceContacts
            .where(
              (c) => (c['phones'] as List).any(
                (p) =>
                    ContactRepository.normalizeNumber(p['number'] as String) ==
                    phone,
              ),
            )
            .toList();
      });
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => setMockContacts(fakeFavContactNumbers));

  test('Loads all contacts sorted by name with clean numbers', () async {
    expect(await ContactRepository().getAllItems(), fakeAllContacts);
    final first = (await ContactRepository().getAllItems()).first;
    expect(first.name, 'Alligator');
  });

  test('Loads fav contacts in the order the user chose', () async {
    final favs = await ContactRepository().getFavItems();
    expect(favs, fakeFavContacts);
    expect(favs.map((c) => c.name), ['Cat', 'Dog', 'Gorilla']);
  });

  test('Keeps a fav number whose contact was deleted', () async {
    setMockContacts(['5550000']);
    final favs = await ContactRepository().getFavItems();
    expect(favs.single.id, '5550000');
    expect(favs.single.name, '5550000');
  });

  test('Normalizes phone numbers', () {
    expect(
      ContactRepository.normalizeNumber('+52 (55) 1234-5678'),
      '+525512345678',
    );
  });
}
