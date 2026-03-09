// ============================================================
// data/repositories/emergency_contact_repository.dart
// ============================================================

import '../models/emergency_contact.dart';

abstract class EmergencyContactRepository {
  List<EmergencyContactModel> getAll();
  void add(EmergencyContactModel contact);
  void update(EmergencyContactModel contact);
  void remove(String id);
}

class DummyEmergencyContactRepository implements EmergencyContactRepository {
  static final DummyEmergencyContactRepository _instance =
      DummyEmergencyContactRepository._internal();
  factory DummyEmergencyContactRepository() => _instance;
  DummyEmergencyContactRepository._internal();

  final List<EmergencyContactModel> _contacts = [
    EmergencyContactModel(
      id: '1',
      name: 'Abbu (Father)',
      phone: '01711122233',
      relation: 'Father',
    ),
    EmergencyContactModel(
      id: '2',
      name: 'Ammu (Mother)',
      phone: '01811122233',
      relation: 'Mother',
    ),
  ];

  @override
  List<EmergencyContactModel> getAll() => List.unmodifiable(_contacts);

  @override
  void add(EmergencyContactModel contact) => _contacts.add(contact);

  @override
  void update(EmergencyContactModel contact) {
    final idx = _contacts.indexWhere((c) => c.id == contact.id);
    if (idx != -1) _contacts[idx] = contact;
  }

  @override
  void remove(String id) => _contacts.removeWhere((c) => c.id == id);
}
