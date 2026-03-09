// ============================================================
// data/repositories/ambulance_repository.dart
// Dummy in-memory ambulance repository
// ============================================================

import '../models/ambulance.dart';

abstract class AmbulanceRepository {
  List<AmbulanceModel> getAll();
  void add(AmbulanceModel ambulance);
  void remove(String id);
}

class DummyAmbulanceRepository implements AmbulanceRepository {
  static final DummyAmbulanceRepository _instance =
      DummyAmbulanceRepository._internal();
  factory DummyAmbulanceRepository() => _instance;
  DummyAmbulanceRepository._internal();

  final List<AmbulanceModel> _ambulances = [
    AmbulanceModel(
      id: '1',
      driverName: 'Jalal Ahmed',
      phone: '01755667788',
      vehicleNumber: 'Dhaka Metro-Ga 11-1234',
      area: 'Dhaka, Gulshan',
      addedAt: DateTime(2024, 1, 10),
    ),
    AmbulanceModel(
      id: '2',
      driverName: 'Monir Hossain',
      phone: '01866778899',
      vehicleNumber: 'Dhaka Metro-Ka 22-5678',
      area: 'Dhaka, Uttara',
      addedAt: DateTime(2024, 2, 14),
    ),
    AmbulanceModel(
      id: '3',
      driverName: 'Sabrina Islam',
      phone: '01955443322',
      vehicleNumber: 'CTG Metro-Kha 33-9012',
      area: 'Chittagong, Nasirabad',
      addedAt: DateTime(2024, 3, 22),
    ),
  ];

  @override
  List<AmbulanceModel> getAll() => List.unmodifiable(_ambulances);

  @override
  void add(AmbulanceModel ambulance) => _ambulances.add(ambulance);

  @override
  void remove(String id) => _ambulances.removeWhere((a) => a.id == id);
}
