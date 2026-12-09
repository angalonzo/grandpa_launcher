import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:grandpa_launcher/models/item.dart';

const fakeAllContacts = [
  Item('1234', 'Alligator', null),
  Item('2345', 'Bat', null),
  Item('3456', 'Cat', null),
  Item('4567', 'Dog', null),
  Item('5678', 'Elephant', null),
  Item('6789', 'Fox', null),
  Item('7890', 'Gorilla', null),
];

const fakeFavContactNumbers = ['3456', '4567', '7890'];

List<Item> get fakeFavContacts => [
  for (final number in fakeFavContactNumbers)
    fakeAllContacts.firstWhere((item) => item.id == number),
];

/// Contacts as the `flutter_contacts` plugin returns them: unsorted and with
/// formatted numbers.
List<Map<String, dynamic>> get fakeDeviceContacts => [
  for (final contact in fakeAllContacts.reversed)
    Contact(
      id: contact.id,
      displayName: contact.name,
      phones: [
        Phone(
          number: '${contact.id.substring(0, 2)} ${contact.id.substring(2)}',
        ),
      ],
    ).toJson(),
];
