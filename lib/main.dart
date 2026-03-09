// ============================================================
// main.dart  —  No Riverpod, no external state packages.
// Pure Flutter: ChangeNotifier + InheritedNotifier.
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/constants.dart';
import 'presentation/themes/app_theme.dart';
import 'providers/app_state.dart';
import 'routes/app_routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const EmergencyHelpApp());
}

class EmergencyHelpApp extends StatefulWidget {
  const EmergencyHelpApp({super.key});

  @override
  State<EmergencyHelpApp> createState() => _EmergencyHelpAppState();
}

class _EmergencyHelpAppState extends State<EmergencyHelpApp> {
  // Single AppState instance lives here for the app's lifetime
  final _appState = AppState();

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStateProvider(
      state: _appState,
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        initialRoute: AppConstants.routeSplash,
        routes: AppRoutes.routes,
        onUnknownRoute: (settings) => MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Not Found')),
            body: const Center(child: Text('Page not found')),
          ),
        ),
      ),
    );
  }
}
