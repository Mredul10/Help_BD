import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../core/helpers.dart';
import '../../providers/app_state.dart';
import '../widgets/ambulance_card.dart';

class AmbulanceFinderScreen extends StatelessWidget {
  const AmbulanceFinderScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final state = AppStateProvider.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('🚑 Ambulance Finder'),
        actions: [IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => Navigator.of(context).pushNamed(AppConstants.routeAmbulanceDetails))],
      ),
      body: ListenableBuilder(
        listenable: state,
        builder: (context, _) {
          final list = state.ambulances;
          if (list.isEmpty) return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Icon(Icons.local_shipping_outlined, size: 60, color: Colors.grey),
            const SizedBox(height: 12),
            const Text('No ambulances registered'),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: () => Navigator.of(context).pushNamed(AppConstants.routeAmbulanceDetails), child: const Text('Add Ambulance')),
          ]));
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            itemBuilder: (_, i) => AmbulanceCard(
              ambulance: list[i],
              onCall: () => AppHelpers.showSnack(context, 'Calling ${list[i].driverName}...'),
              onDelete: () { state.removeAmbulance(list[i].id); AppHelpers.showSnack(context, 'Removed'); },
            ),
          );
        },
      ),
    );
  }
}
