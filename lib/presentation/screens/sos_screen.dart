import 'package:flutter/material.dart';
import '../../core/helpers.dart';
import '../../providers/app_state.dart';
import '../themes/app_colors.dart';
import '../widgets/sos_button.dart';

class SOSScreen extends StatefulWidget {
  const SOSScreen({super.key});
  @override State<SOSScreen> createState() => _State();
}

class _State extends State<SOSScreen> {
  bool _isOnline  = true;
  bool _alertSent = false;

  void _triggerSOS() async {
    final state = AppStateProvider.of(context);
    state.triggerSOS();
    setState(() => _alertSent = false);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      setState(() => _alertSent = true);
      AppHelpers.showSnack(context, _isOnline ? '🆘 SOS alert sent!' : '📳 Offline SOS — SMS sent!');
    }
  }

  void _cancelSOS() {
    AppStateProvider.of(context).cancelSOS();
    setState(() => _alertSent = false);
    AppHelpers.showSnack(context, 'SOS cancelled');
  }

  @override
  Widget build(BuildContext context) {
    final state    = AppStateProvider.of(context);
    final contacts = state.contacts;
    final profile  = state.profile;

    return Scaffold(
      appBar: AppBar(title: const Text('🆘 SOS Emergency')),
      body: ListenableBuilder(
        listenable: state,
        builder: (context, _) {
          final sosActive = state.sosActive;
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(children: [
                const SizedBox(height: 24),
                // Online/Offline toggle
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: _isOnline ? AppColors.success.withOpacity(0.1) : AppColors.warning.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _isOnline ? AppColors.success.withOpacity(0.3) : AppColors.warning.withOpacity(0.3)),
                  ),
                  child: Row(children: [
                    Icon(_isOnline ? Icons.wifi : Icons.wifi_off, color: _isOnline ? AppColors.success : AppColors.warning, size: 20),
                    const SizedBox(width: 10),
                    Expanded(child: Text(_isOnline ? 'Online — Internet Connected' : 'Offline — SMS Mode',
                      style: TextStyle(color: _isOnline ? AppColors.success : AppColors.warning, fontWeight: FontWeight.w600, fontSize: 13))),
                    Switch.adaptive(value: _isOnline, activeColor: AppColors.success, onChanged: (v) => setState(() => _isOnline = v)),
                  ]),
                ),
                const SizedBox(height: 32),
                SOSButton(isActive: sosActive, onPressed: sosActive ? _cancelSOS : _triggerSOS),
                const SizedBox(height: 16),
                Text(
                  sosActive ? (_alertSent ? '✅ Alert sent!' : '⏳ Sending alert...') : 'Press SOS to alert emergency services',
                  style: TextStyle(color: sosActive ? AppColors.primary : AppColors.textSecondary, fontWeight: sosActive ? FontWeight.w700 : FontWeight.w400, fontSize: 14),
                  textAlign: TextAlign.center,
                ),
                if (sosActive) ...[
                  const SizedBox(height: 8),
                  TextButton(onPressed: _cancelSOS, child: const Text('Cancel SOS', style: TextStyle(color: AppColors.textSecondary))),
                ],
                const SizedBox(height: 32),
                _InfoCard(Icons.location_on_outlined, AppColors.info, 'Your Location', profile.location, '📡 GPS Active'),
                const SizedBox(height: 10),
                _InfoCard(Icons.bloodtype_outlined, AppColors.primary, 'Blood Group', profile.bloodGroup, 'Shared with responders'),
                const SizedBox(height: 20),
                Align(alignment: Alignment.centerLeft, child: Text('Alert will notify', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700))),
                const SizedBox(height: 12),
                const _AlertTarget(Icons.local_police_outlined, 'Police — 999', AppColors.info),
                const _AlertTarget(Icons.local_shipping_outlined, 'Ambulance — 199', AppColors.primary),
                const _AlertTarget(Icons.local_fire_department_outlined, 'Fire Service — 102', AppColors.warning),
                if (contacts.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Align(alignment: Alignment.centerLeft, child: Text('Personal Contacts (${contacts.length})', style: Theme.of(context).textTheme.bodyMedium)),
                  const SizedBox(height: 8),
                  ...contacts.map((c) => _AlertTarget(Icons.person_outline, '${c.name} — ${c.phone}', AppColors.success)),
                ],
                const SizedBox(height: 40),
              ]),
            ),
          );
        },
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon; final Color color; final String title; final String subtitle; final String trailing;
  const _InfoCard(this.icon, this.color, this.title, this.subtitle, this.trailing);
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 8, offset: const Offset(0,2))]),
    child: Row(children: [
      Icon(icon, color: color, size: 24), const SizedBox(width: 12),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
        Text(subtitle, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
      ]),
      const Spacer(),
      Text(trailing, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
    ]),
  );
}

class _AlertTarget extends StatelessWidget {
  final IconData icon; final String label; final Color color;
  const _AlertTarget(this.icon, this.label, this.color);
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 6),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(color: color.withOpacity(0.07), borderRadius: BorderRadius.circular(12)),
    child: Row(children: [
      Icon(icon, color: color, size: 18), const SizedBox(width: 10),
      Text(label, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w600)),
    ]),
  );
}
