// ============================================================
// providers/app_state.dart
// Global app state using pure Flutter ChangeNotifier.
// No external packages required.
// Wrap your app with AppStateProvider to access state anywhere.
// ============================================================

import 'package:flutter/material.dart';

import '../data/models/ambulance.dart';
import '../data/models/blood_request.dart';
import '../data/models/donor.dart';
import '../data/models/emergency_contact.dart';
import '../data/models/hospital.dart';
import '../data/repositories/ambulance_repository.dart';
import '../data/repositories/blood_request_repository.dart';
import '../data/repositories/donor_repository.dart';
import '../data/repositories/emergency_contact_repository.dart';
import '../data/repositories/hospital_repository.dart';

// ----------------------------------------------------------------
// UserProfile value object
// ----------------------------------------------------------------
class UserProfile {
  final String name;
  final String phone;
  final String bloodGroup;
  final String location;

  const UserProfile({
    required this.name,
    required this.phone,
    required this.bloodGroup,
    required this.location,
  });

  UserProfile copyWith({
    String? name,
    String? phone,
    String? bloodGroup,
    String? location,
  }) =>
      UserProfile(
        name: name ?? this.name,
        phone: phone ?? this.phone,
        bloodGroup: bloodGroup ?? this.bloodGroup,
        location: location ?? this.location,
      );
}

// ----------------------------------------------------------------
// AppState — single ChangeNotifier holding all app state
// ----------------------------------------------------------------
class AppState extends ChangeNotifier {
  // Singleton repositories (in-memory)
  final _donorRepo     = DummyDonorRepository();
  final _ambulanceRepo = DummyAmbulanceRepository();
  final _requestRepo   = DummyBloodRequestRepository();
  final _hospitalRepo  = DummyHospitalRepository();
  final _contactRepo   = DummyEmergencyContactRepository();

  // ---- Donors ----
  List<DonorModel> get donors => _donorRepo.getAll().toList();

  void addDonor(DonorModel donor) {
    _donorRepo.add(donor);
    notifyListeners();
  }

  void removeDonor(String id) {
    _donorRepo.remove(id);
    notifyListeners();
  }

  List<DonorModel> donorsByBloodGroup(String bg) =>
      bg.isEmpty ? donors : _donorRepo.filterByBloodGroup(bg).toList();

  // ---- Ambulances ----
  List<AmbulanceModel> get ambulances => _ambulanceRepo.getAll().toList();

  void addAmbulance(AmbulanceModel ambulance) {
    _ambulanceRepo.add(ambulance);
    notifyListeners();
  }

  void removeAmbulance(String id) {
    _ambulanceRepo.remove(id);
    notifyListeners();
  }

  // ---- Blood Requests ----
  List<BloodRequestModel> get bloodRequests => _requestRepo.getAll().toList();

  void addBloodRequest(BloodRequestModel request) {
    _requestRepo.add(request);
    notifyListeners();
  }

  void removeBloodRequest(String id) {
    _requestRepo.remove(id);
    notifyListeners();
  }

  // ---- Hospitals ----
  List<HospitalModel> get hospitals => _hospitalRepo.getAll().toList();

  // ---- Emergency Contacts ----
  List<EmergencyContactModel> get contacts => _contactRepo.getAll().toList();

  void addContact(EmergencyContactModel contact) {
    _contactRepo.add(contact);
    notifyListeners();
  }

  void updateContact(EmergencyContactModel contact) {
    _contactRepo.update(contact);
    notifyListeners();
  }

  void removeContact(String id) {
    _contactRepo.remove(id);
    notifyListeners();
  }

  // ---- SOS ----
  bool _sosActive = false;
  bool get sosActive => _sosActive;

  void triggerSOS() {
    _sosActive = true;
    notifyListeners();
  }

  void cancelSOS() {
    _sosActive = false;
    notifyListeners();
  }

  // ---- User Profile ----
  UserProfile _profile = const UserProfile(
    name: 'Demo User',
    phone: '01700000000',
    bloodGroup: 'B+',
    location: 'Dhaka, Bangladesh',
  );
  UserProfile get profile => _profile;

  void updateProfile(UserProfile p) {
    _profile = p;
    notifyListeners();
  }
}

// ----------------------------------------------------------------
// AppStateProvider — InheritedNotifier wrapping AppState
// Place at the top of the widget tree (in main.dart)
// Access via: AppStateProvider.of(context)
// ----------------------------------------------------------------
class AppStateProvider extends InheritedNotifier<AppState> {
  const AppStateProvider({
    super.key,
    required AppState state,
    required super.child,
  }) : super(notifier: state);

  /// Access AppState anywhere below this widget in the tree.
  static AppState of(BuildContext context) {
    final provider =
        context.dependOnInheritedWidgetOfExactType<AppStateProvider>();
    assert(provider != null, 'No AppStateProvider found in widget tree');
    return provider!.notifier!;
  }
}
