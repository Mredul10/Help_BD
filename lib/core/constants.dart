// ============================================================
// core/constants.dart
// App-wide constants: strings, blood groups, dummy data seeds
// ============================================================

class AppConstants {
  AppConstants._();

  static const String appName = 'Emergency Help BD';
  static const String appTagline = 'জরুরি সহায়তা • Emergency Assistance';

  // Blood groups available in Bangladesh
  static const List<String> bloodGroups = [
    'A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-',
  ];

  // Dummy divisions of Bangladesh
  static const List<String> divisions = [
    'Dhaka', 'Chittagong', 'Rajshahi', 'Khulna',
    'Barisal', 'Sylhet', 'Rangpur', 'Mymensingh',
  ];

  // Emergency numbers in Bangladesh
  static const String policeNumber    = '999';
  static const String ambulanceNumber = '199';
  static const String fireService     = '102';
  static const String nationalHelpline = '16000';

  // Route names
  static const String routeSplash              = '/';
  static const String routeOnboarding1         = '/onboarding1';
  static const String routeOnboarding2         = '/onboarding2';
  static const String routeOnboarding3         = '/onboarding3';
  static const String routeLogin               = '/login';
  static const String routeHome                = '/home';
  static const String routeBloodDonorFinder    = '/blood-donor-finder';
  static const String routeDonorRegistration   = '/donor-registration';
  static const String routeBloodRequest        = '/blood-request';
  static const String routeAmbulanceFinder     = '/ambulance-finder';
  static const String routeAmbulanceDetails    = '/ambulance-details';
  static const String routeHospitalMap         = '/hospital-map';
  static const String routeEmergencyContacts   = '/emergency-contacts';
  static const String routeSOS                 = '/sos';
  static const String routeProfile             = '/profile';
}
