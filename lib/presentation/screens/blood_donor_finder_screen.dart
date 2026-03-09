import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../core/helpers.dart';
import '../../providers/app_state.dart';
import '../themes/app_colors.dart';
import '../widgets/donor_card.dart';

class BloodDonorFinderScreen extends StatefulWidget {
  const BloodDonorFinderScreen({super.key});
  @override State<BloodDonorFinderScreen> createState() => _State();
}

class _State extends State<BloodDonorFinderScreen> {
  String _selectedBG = '';

  @override
  Widget build(BuildContext context) {
    final state   = AppStateProvider.of(context);
    final filtered = state.donorsByBloodGroup(_selectedBG);

    return Scaffold(
      appBar: AppBar(
        title: const Text('🩸 Blood Donor Finder'),
        actions: [IconButton(icon: const Icon(Icons.person_add_outlined), onPressed: () => Navigator.of(context).pushNamed(AppConstants.routeDonorRegistration))],
      ),
      body: Column(children: [
        Container(
          color: AppColors.primary,
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              _Chip('All', _selectedBG.isEmpty, () => setState(() => _selectedBG = '')),
              ...AppConstants.bloodGroups.map((bg) => _Chip(bg, _selectedBG == bg, () => setState(() => _selectedBG = bg))),
            ]),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
          child: Align(alignment: Alignment.centerLeft, child: Text('${filtered.length} donor(s) found', style: Theme.of(context).textTheme.bodyMedium)),
        ),
        Expanded(
          child: ListenableBuilder(
            listenable: state,
            builder: (context, _) {
              final list = state.donorsByBloodGroup(_selectedBG);
              if (list.isEmpty) return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Icon(Icons.search_off, size: 60, color: AppColors.textHint),
                const SizedBox(height: 12),
                Text('No donors found${_selectedBG.isNotEmpty ? " for $_selectedBG" : ""}'),
                const SizedBox(height: 8),
                ElevatedButton(onPressed: () => Navigator.of(context).pushNamed(AppConstants.routeDonorRegistration), child: const Text('Register a Donor')),
              ]));
              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                itemCount: list.length,
                itemBuilder: (_, i) => DonorCard(
                  donor: list[i],
                  onCall: () => AppHelpers.showSnack(context, 'Calling ${list[i].name}...'),
                  onDelete: () { state.removeDonor(list[i].id); AppHelpers.showSnack(context, 'Removed'); },
                ),
              );
            },
          ),
        ),
      ]),
    );
  }
}

Widget _Chip(String label, bool selected, VoidCallback onTap) => GestureDetector(
  onTap: onTap,
  child: AnimatedContainer(
    duration: const Duration(milliseconds: 200),
    margin: const EdgeInsets.only(right: 8),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
    decoration: BoxDecoration(color: selected ? Colors.white : Colors.white24, borderRadius: BorderRadius.circular(20)),
    child: Text(label, style: TextStyle(color: selected ? AppColors.primary : Colors.white, fontWeight: selected ? FontWeight.w700 : FontWeight.w500, fontSize: 13)),
  ),
);
