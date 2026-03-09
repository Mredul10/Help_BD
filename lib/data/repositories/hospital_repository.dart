// ============================================================
// data/repositories/hospital_repository.dart
// Dummy hospital data with Dhaka/BD coordinates
// ============================================================

import '../models/hospital.dart';

abstract class HospitalRepository {
  List<HospitalModel> getAll();
}

class DummyHospitalRepository implements HospitalRepository {
  static final DummyHospitalRepository _instance =
      DummyHospitalRepository._internal();
  factory DummyHospitalRepository() => _instance;
  DummyHospitalRepository._internal();

  final List<HospitalModel> _hospitals = [
    HospitalModel(
      id: '1',
      name: 'Dhaka Medical College Hospital',
      address: 'Secretariat Rd, Dhaka 1000',
      phone: '02-55165088',
      lat: 23.7261,
      lng: 90.3983,
      services: ['Emergency', 'ICU', 'Blood Bank', 'Surgery'],
    ),
    HospitalModel(
      id: '2',
      name: 'Square Hospital',
      address: '18/F Bir Uttam Qazi Nuruzzaman Sarak, Dhaka',
      phone: '10616',
      lat: 23.7516,
      lng: 90.3805,
      services: ['Emergency', 'Cardiac', 'Neurology'],
    ),
    HospitalModel(
      id: '3',
      name: 'Apollo Hospitals Dhaka',
      address: 'Plot 81, Block E, Bashundhara R/A, Dhaka',
      phone: '10678',
      lat: 23.8103,
      lng: 90.4255,
      services: ['Emergency', 'Oncology', 'Ortho', 'ICU'],
    ),
    HospitalModel(
      id: '4',
      name: 'Chittagong Medical College Hospital',
      address: 'K.B Fazlul Kader Road, Chittagong',
      phone: '031-619800',
      lat: 22.3569,
      lng: 91.8000,
      services: ['Emergency', 'Blood Bank', 'Burns Unit'],
    ),
    HospitalModel(
      id: '5',
      name: 'Sylhet MAG Osmani Medical College',
      address: 'Shahjalal Road, Sylhet',
      phone: '0821-716476',
      lat: 24.8998,
      lng: 91.8687,
      services: ['Emergency', 'Gynae', 'Pediatrics'],
    ),
  ];

  @override
  List<HospitalModel> getAll() => List.unmodifiable(_hospitals);
}
