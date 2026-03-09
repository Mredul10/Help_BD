// ============================================================
// routes/app_routes.dart
// Named route configuration for the entire app
// ============================================================

import 'package:flutter/material.dart';

import '../core/constants.dart';
import '../presentation/screens/ambulance_details_screen.dart';
import '../presentation/screens/ambulance_finder_screen.dart';
import '../presentation/screens/blood_donor_finder_screen.dart';
import '../presentation/screens/blood_request_screen.dart';
import '../presentation/screens/donor_registration_screen.dart';
import '../presentation/screens/emergency_contacts_screen.dart';
import '../presentation/screens/home_screen.dart';
import '../presentation/screens/hospital_map_screen.dart';
import '../presentation/screens/login_screen.dart';
import '../presentation/screens/onboarding1_screen.dart';
import '../presentation/screens/onboarding2_screen.dart';
import '../presentation/screens/onboarding3_screen.dart';
import '../presentation/screens/profile_screen.dart';
import '../presentation/screens/sos_screen.dart';
import '../presentation/screens/splash_screen.dart';

class AppRoutes {
  AppRoutes._();

  static Map<String, WidgetBuilder> get routes => {
        AppConstants.routeSplash:            (_) => const SplashScreen(),
        AppConstants.routeOnboarding1:        (_) => const Onboarding1Screen(),
        AppConstants.routeOnboarding2:        (_) => const Onboarding2Screen(),
        AppConstants.routeOnboarding3:        (_) => const Onboarding3Screen(),
        AppConstants.routeLogin:              (_) => const LoginScreen(),
        AppConstants.routeHome:               (_) => const HomeScreen(),
        AppConstants.routeBloodDonorFinder:   (_) => const BloodDonorFinderScreen(),
        AppConstants.routeDonorRegistration:  (_) => const DonorRegistrationScreen(),
        AppConstants.routeBloodRequest:       (_) => const BloodRequestScreen(),
        AppConstants.routeAmbulanceFinder:    (_) => const AmbulanceFinderScreen(),
        AppConstants.routeAmbulanceDetails:   (_) => const AmbulanceDetailsScreen(),
        AppConstants.routeHospitalMap:        (_) => const HospitalMapScreen(),
        AppConstants.routeEmergencyContacts:  (_) => const EmergencyContactsScreen(),
        AppConstants.routeSOS:                (_) => const SOSScreen(),
        AppConstants.routeProfile:            (_) => const ProfileScreen(),
      };

  /// Push replacement so back doesn't go to previous screen
  static void navigateTo(BuildContext context, String route,
      {bool replace = false}) {
    if (replace) {
      Navigator.of(context).pushReplacementNamed(route);
    } else {
      Navigator.of(context).pushNamed(route);
    }
  }
}
