import 'package:flutter_contacts/flutter_contacts.dart';
import '../constants/keys.dart';
import '../models/interfaces/data_repository.dart';
import '../models/item.dart' as item;
import '../utils/shared_prefs.dart';

class ContactRepository implements DataRepository {
  static const _properties = {
    ContactProperty.phone,
    ContactProperty.photoThumbnail,
  };

  @override
  Future<List<item.Item>> getAllItems() async {
    final allContacts = await FlutterContacts.getAll(properties: _properties);
    allContacts.sort(
      (a, b) => (a.displayName ?? '').toLowerCase().compareTo(
        (b.displayName ?? '').toLowerCase(),
      ),
    );
    return _toDistinctItems(allContacts);
  }

  @override
  Future<List<item.Item>> getFavItems() async {
    final favContactNumbers = await SharedPrefs().getList(keyFavContacts);
    final favContacts = <item.Item>[];
    for (final number in favContactNumbers) {
      final matches = await FlutterContacts.getAll(
        properties: _properties,
        filter: ContactFilter.phone(number),
      );
      favContacts.add(_toItem(number, matches));
    }
    return favContacts;
  }

  @override
  void setFavItems(List<String> favNumbers) {
    SharedPrefs().setList(keyFavContacts, favNumbers);
  }

  static String normalizeNumber(String number) =>
      number.replaceAll(RegExp('[^a-zA-Z0-9+]+'), '');

  List<item.Item> _toDistinctItems(Iterable<Contact> contacts) {
    final items = <item.Item>{};

    for (final contact in contacts) {
      final numbers = {
        for (final phone in contact.phones) normalizeNumber(phone.number),
      }..remove('');

      for (final number in numbers) {
        items.add(
          item.Item(
            number,
            contact.displayName ?? number,
            contact.photo?.thumbnail,
          ),
        );
      }
    }
    return items.toList();
  }

  item.Item _toItem(String number, List<Contact> contacts) {
    if (contacts.isEmpty) {
      // The contact was deleted: still show the number so it can be called.
      return item.Item(number, number, null);
    }
    final contact = contacts.first;
    return item.Item(
      number,
      contact.displayName ?? number,
      contact.photo?.thumbnail,
    );
  }
}
