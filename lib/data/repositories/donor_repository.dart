// ============================================================
// data/repositories/donor_repository.dart
// Dummy in-memory repository — swap with Firebase Firestore later
// ============================================================

import '../models/donor.dart';

abstract class DonorRepository {
  List<DonorModel> getAll();
  void add(DonorModel donor);
  void remove(String id);
  List<DonorModel> filterByBloodGroup(String bloodGroup);
}

class DummyDonorRepository implements DonorRepository {
  // Singleton so data persists during app session
  static final DummyDonorRepository _instance =
      DummyDonorRepository._internal();
  factory DummyDonorRepository() => _instance;
  DummyDonorRepository._internal();

  final List<DonorModel> _donors = [
    DonorModel(
      id: '1',
      name: 'Rahim Uddin',
      phone: '01711234567',
      bloodGroup: 'B+',
      location: 'Dhaka, Mirpur',
      registeredAt: DateTime(2024, 1, 15),
    ),
    DonorModel(
      id: '2',
      name: 'Fatema Begum',
      phone: '01812345678',
      bloodGroup: 'A+',
      location: 'Dhaka, Dhanmondi',
      registeredAt: DateTime(2024, 2, 20),
    ),
    DonorModel(
      id: '3',
      name: 'Karim Hossain',
      phone: '01912345678',
      bloodGroup: 'O+',
      location: 'Chittagong, Agrabad',
      registeredAt: DateTime(2024, 3, 5),
    ),
    DonorModel(
      id: '4',
      name: 'Nasrin Akter',
      phone: '01611223344',
      bloodGroup: 'AB+',
      location: 'Sylhet, Zindabazar',
      registeredAt: DateTime(2024, 3, 18),
    ),
  ];

  @override
  List<DonorModel> getAll() => List.unmodifiable(_donors);

  @override
  void add(DonorModel donor) => _donors.add(donor);

  @override
  void remove(String id) => _donors.removeWhere((d) => d.id == id);

  @override
  List<DonorModel> filterByBloodGroup(String bloodGroup) =>
      _donors.where((d) => d.bloodGroup == bloodGroup).toList();
}
