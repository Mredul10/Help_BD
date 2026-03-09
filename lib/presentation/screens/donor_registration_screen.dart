import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../core/helpers.dart';
import '../../data/models/donor.dart';
import '../../providers/app_state.dart';
import '../themes/app_colors.dart';

class DonorRegistrationScreen extends StatefulWidget {
  const DonorRegistrationScreen({super.key});
  @override State<DonorRegistrationScreen> createState() => _State();
}

class _State extends State<DonorRegistrationScreen> {
  final _formKey  = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  String _selectedBG  = AppConstants.bloodGroups.first;
  String _selectedDiv = AppConstants.divisions.first;
  bool _saving = false;

  @override
  void dispose() { _nameCtrl.dispose(); _phoneCtrl.dispose(); super.dispose(); }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    await Future.delayed(const Duration(milliseconds: 400));
    AppStateProvider.of(context).addDonor(DonorModel(
      id: AppHelpers.generateId(),
      name: _nameCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      bloodGroup: _selectedBG,
      location: _selectedDiv,
      registeredAt: DateTime.now(),
    ));
    if (mounted) {
      setState(() => _saving = false);
      AppHelpers.showSnack(context, '✅ Donor registered!');
      Future.delayed(const Duration(milliseconds: 700), () { if (mounted) Navigator.of(context).pop(); });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register as Donor')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _Header(Icons.person_outline, 'Personal Info'),
            const SizedBox(height: 12),
            TextFormField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Full Name *', prefixIcon: Icon(Icons.person_outline)),
              validator: (v) => v == null || v.trim().length < 2 ? 'Enter full name' : null),
            const SizedBox(height: 14),
            TextFormField(controller: _phoneCtrl, keyboardType: TextInputType.phone, maxLength: 11,
              decoration: const InputDecoration(labelText: 'Phone *', hintText: '01XXXXXXXXX', prefixIcon: Icon(Icons.phone_outlined), counterText: ''),
              validator: (v) { if (v == null || v.isEmpty) return 'Required'; if (!AppHelpers.isValidBDPhone(v)) return 'Invalid BD number'; return null; }),
            const SizedBox(height: 20),
            _Header(Icons.bloodtype_outlined, 'Blood Group'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: AppConstants.bloodGroups.map((bg) {
                final sel = _selectedBG == bg;
                return GestureDetector(
                  onTap: () => setState(() => _selectedBG = bg),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 70, height: 48,
                    decoration: BoxDecoration(
                      color: sel ? AppHelpers.bloodGroupColor(bg) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: sel ? AppHelpers.bloodGroupColor(bg) : AppColors.divider, width: sel ? 2 : 1),
                      boxShadow: sel ? [BoxShadow(color: AppHelpers.bloodGroupColor(bg).withOpacity(0.3), blurRadius: 8, offset: const Offset(0,3))] : [],
                    ),
                    alignment: Alignment.center,
                    child: Text(bg, style: TextStyle(color: sel ? Colors.white : AppColors.textPrimary, fontWeight: FontWeight.w700, fontSize: 14)),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            _Header(Icons.location_on_outlined, 'Location'),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedDiv,
              decoration: const InputDecoration(labelText: 'Division', prefixIcon: Icon(Icons.map_outlined)),
              items: AppConstants.divisions.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
              onChanged: (v) => setState(() => _selectedDiv = v!),
            ),
            const SizedBox(height: 32),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: _saving ? null : _submit,
              child: _saving ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Text('Register as Blood Donor'),
            )),
          ]),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final IconData icon; final String title;
  const _Header(this.icon, this.title);
  @override
  Widget build(BuildContext context) => Row(children: [
    Icon(icon, color: AppColors.primary, size: 18),
    const SizedBox(width: 8),
    Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
  ]);
}
