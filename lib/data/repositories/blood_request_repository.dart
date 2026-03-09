// ============================================================
// data/repositories/blood_request_repository.dart
// ============================================================

import '../models/blood_request.dart';

abstract class BloodRequestRepository {
  List<BloodRequestModel> getAll();
  void add(BloodRequestModel request);
  void remove(String id);
}

class DummyBloodRequestRepository implements BloodRequestRepository {
  static final DummyBloodRequestRepository _instance =
      DummyBloodRequestRepository._internal();
  factory DummyBloodRequestRepository() => _instance;
  DummyBloodRequestRepository._internal();

  final List<BloodRequestModel> _requests = [
    BloodRequestModel(
      id: '1',
      requesterName: 'Aisha Khanam',
      phone: '01722334455',
      bloodGroup: 'O-',
      units: 2,
      hospital: 'Dhaka Medical College',
      location: 'Dhaka',
      requestedAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    BloodRequestModel(
      id: '2',
      requesterName: 'Hasan Ali',
      phone: '01833445566',
      bloodGroup: 'A+',
      units: 1,
      hospital: 'Square Hospital',
      location: 'Dhaka, Panthapath',
      requestedAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
  ];

  @override
  List<BloodRequestModel> getAll() => List.unmodifiable(_requests);

  @override
  void add(BloodRequestModel request) => _requests.add(request);

  @override
  void remove(String id) => _requests.removeWhere((r) => r.id == id);
}
