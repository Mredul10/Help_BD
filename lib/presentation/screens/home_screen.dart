// ============================================================
// screens/home_screen.dart
// ============================================================

import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../providers/app_state.dart';
import '../themes/app_colors.dart';
import '../widgets/feature_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateProvider.of(context);
    final profile = state.profile;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 180,
            pinned: true,
            backgroundColor: AppColors.primary,
            actions: [
              IconButton(
                icon: const Icon(Icons.person_outline, color: Colors.white),
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppConstants.routeProfile),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration:
                    const BoxDecoration(gradient: AppColors.heroGradient),
                padding: const EdgeInsets.fromLTRB(20, 80, 20, 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, ${profile.name.split(' ').first} 👋',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    const Text('How can we help you today?',
                        style: TextStyle(color: Colors.white70, fontSize: 13)),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: ListenableBuilder(
              listenable: state,
              builder: (context, _) {
                final donors   = state.donors;
                final requests = state.bloodRequests;
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Quick stats
                      Row(children: [
                        _StatChip('${donors.length} Donors', Icons.bloodtype, AppColors.primary),
                        const SizedBox(width: 10),
                        _StatChip('${requests.length} Requests', Icons.pending_actions, AppColors.warning),
                        const SizedBox(width: 10),
                        _StatChip('BD 🇧🇩', Icons.location_on, AppColors.success),
                      ]),
                      const SizedBox(height: 24),

                      // SOS banner
                      GestureDetector(
                        onTap: () => Navigator.of(context).pushNamed(AppConstants.routeSOS),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: AppColors.sosGradient,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0,4))],
                          ),
                          child: const Row(children: [
                            Icon(Icons.sos_outlined, color: Colors.white, size: 36),
                            SizedBox(width: 14),
                            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text('🆘 Emergency SOS', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                              SizedBox(height: 3),
                              Text('Tap to send emergency alert', style: TextStyle(color: Colors.white70, fontSize: 12)),
                            ])),
                            Icon(Icons.arrow_forward_ios, color: Colors.white60, size: 16),
                          ]),
                        ),
                      ),
                      const SizedBox(height: 24),

                      Text('Services', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 14),

                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 3,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.88,
                        children: [
                          FeatureCard(title: 'Blood Donor Finder', icon: Icons.bloodtype_outlined, color: AppColors.primary, badge: '${donors.length}', onTap: () => Navigator.of(context).pushNamed(AppConstants.routeBloodDonorFinder)),
                          FeatureCard(title: 'Register as Donor', icon: Icons.person_add_outlined, color: const Color(0xFFE91E63), onTap: () => Navigator.of(context).pushNamed(AppConstants.routeDonorRegistration)),
                          FeatureCard(title: 'Blood Request', icon: Icons.water_drop_outlined, color: AppColors.warning, badge: '${requests.length}', onTap: () => Navigator.of(context).pushNamed(AppConstants.routeBloodRequest)),
                          FeatureCard(title: 'Ambulance Finder', icon: Icons.local_shipping_outlined, color: AppColors.info, onTap: () => Navigator.of(context).pushNamed(AppConstants.routeAmbulanceFinder)),
                          FeatureCard(title: 'Add Ambulance', icon: Icons.add_circle_outline, color: const Color(0xFF00897B), onTap: () => Navigator.of(context).pushNamed(AppConstants.routeAmbulanceDetails)),
                          FeatureCard(title: 'Hospital Map', icon: Icons.local_hospital_outlined, color: const Color(0xFF7B1FA2), onTap: () => Navigator.of(context).pushNamed(AppConstants.routeHospitalMap)),
                          FeatureCard(title: 'Emergency Contacts', icon: Icons.contacts_outlined, color: const Color(0xFFFF6F00), onTap: () => Navigator.of(context).pushNamed(AppConstants.routeEmergencyContacts)),
                          FeatureCard(title: 'My Profile', icon: Icons.person_outline, color: const Color(0xFF1565C0), onTap: () => Navigator.of(context).pushNamed(AppConstants.routeProfile)),
                          FeatureCard(title: 'SOS Alert', icon: Icons.sos_outlined, color: AppColors.primary, onTap: () => Navigator.of(context).pushNamed(AppConstants.routeSOS)),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _EmergencyNumbers(),
                      const SizedBox(height: 32),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

Widget _StatChip(String label, IconData icon, Color color) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
  decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
  child: Row(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, color: color, size: 14),
    const SizedBox(width: 5),
    Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700)),
  ]),
);

class _EmergencyNumbers extends StatelessWidget {
  final _numbers = const [
    {'label': 'Police',    'number': '999',   'icon': Icons.local_police_outlined,          'color': Color(0xFF1565C0)},
    {'label': 'Ambulance', 'number': '199',   'icon': Icons.local_shipping_outlined,        'color': Color(0xFFD32F2F)},
    {'label': 'Fire',      'number': '102',   'icon': Icons.local_fire_department_outlined, 'color': Color(0xFFE65100)},
    {'label': 'Helpline',  'number': '16000', 'icon': Icons.phone_in_talk_outlined,         'color': Color(0xFF2E7D32)},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('🚨 Emergency Numbers', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 2.8),
        itemCount: _numbers.length,
        itemBuilder: (_, i) {
          final n = _numbers[i];
          final color = n['color'] as Color;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(14), border: Border.all(color: color.withOpacity(0.3))),
            child: Row(children: [
              Icon(n['icon'] as IconData, color: color, size: 20),
              const SizedBox(width: 8),
              Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                Text(n['label'] as String, style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w600)),
                Text(n['number'] as String, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
              ]),
            ]),
          );
        },
      ),
    ]);
  }
}
