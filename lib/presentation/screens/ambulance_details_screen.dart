import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../core/helpers.dart';
import '../../data/models/ambulance.dart';
import '../../providers/app_state.dart';
import '../themes/app_colors.dart';

class AmbulanceDetailsScreen extends StatefulWidget {
  const AmbulanceDetailsScreen({super.key});
  @override State<AmbulanceDetailsScreen> createState() => _State();
}

class _State extends State<AmbulanceDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _vehicleCtrl = TextEditingController();
  String _div = AppConstants.divisions.first;
  bool _saving = false;

  @override void dispose() { _nameCtrl.dispose(); _phoneCtrl.dispose(); _vehicleCtrl.dispose(); super.dispose(); }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    await Future.delayed(const Duration(milliseconds: 400));
    AppStateProvider.of(context).addAmbulance(AmbulanceModel(
      id: AppHelpers.generateId(),
      driverName: _nameCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      vehicleNumber: _vehicleCtrl.text.trim(),
      area: _div,
      addedAt: DateTime.now(),
    ));
    if (mounted) {
      setState(() => _saving = false);
      AppHelpers.showSnack(context, '✅ Ambulance registered!');
      Future.delayed(const Duration(milliseconds: 700), () { if (mounted) Navigator.of(context).pop(); });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Add Ambulance')),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(key: _formKey, child: Column(children: [
        Container(margin: const EdgeInsets.only(bottom: 24), padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: AppColors.info.withOpacity(0.08), borderRadius: BorderRadius.circular(20)),
          child: const Row(children: [
            Icon(Icons.local_shipping_outlined, color: AppColors.info, size: 40),
            SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Register Ambulance', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
              Text('Add your ambulance to help those in need', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            ])),
          ])),
        TextFormField(controller: _nameCtrl, decoration: const InputDecoration(labelText: "Driver's Full Name *", prefixIcon: Icon(Icons.person_outline)),
          validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null),
        const SizedBox(height: 14),
        TextFormField(controller: _phoneCtrl, keyboardType: TextInputType.phone, maxLength: 11,
          decoration: const InputDecoration(labelText: 'Phone *', hintText: '01XXXXXXXXX', prefixIcon: Icon(Icons.phone_outlined), counterText: ''),
          validator: (v) { if (v == null || v.isEmpty) return 'Required'; if (!AppHelpers.isValidBDPhone(v)) return 'Invalid'; return null; }),
        const SizedBox(height: 14),
        TextFormField(controller: _vehicleCtrl, decoration: const InputDecoration(labelText: 'Vehicle Number *', prefixIcon: Icon(Icons.directions_car_outlined)),
          validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null),
        const SizedBox(height: 14),
        DropdownButtonFormField<String>(value: _div, decoration: const InputDecoration(labelText: 'Area / Division', prefixIcon: Icon(Icons.location_on_outlined)),
          items: AppConstants.divisions.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
          onChanged: (v) => setState(() => _div = v!)),
        const SizedBox(height: 32),
        SizedBox(width: double.infinity, child: ElevatedButton(
          onPressed: _saving ? null : _submit,
          child: _saving ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Text('Register Ambulance'),
        )),
      ])),
    ),
  );
}
