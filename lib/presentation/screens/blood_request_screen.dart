import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../core/helpers.dart';
import '../../data/models/blood_request.dart';
import '../../providers/app_state.dart';
import '../themes/app_colors.dart';

class BloodRequestScreen extends StatefulWidget {
  const BloodRequestScreen({super.key});
  @override State<BloodRequestScreen> createState() => _State();
}

class _State extends State<BloodRequestScreen> with SingleTickerProviderStateMixin {
  late TabController _tabs;
  @override void initState() { super.initState(); _tabs = TabController(length: 2, vsync: this); }
  @override void dispose() { _tabs.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🩸 Blood Requests'),
        bottom: TabBar(controller: _tabs, indicatorColor: Colors.white, labelColor: Colors.white, unselectedLabelColor: Colors.white60,
          tabs: const [Tab(text: 'Active Requests'), Tab(text: 'Make a Request')]),
      ),
      body: TabBarView(controller: _tabs, children: [
        _RequestList(),
        _RequestForm(onSubmitted: () => _tabs.animateTo(0)),
      ]),
    );
  }
}

class _RequestList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final state = AppStateProvider.of(context);
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final requests = state.bloodRequests;
        if (requests.isEmpty) return const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(Icons.water_drop_outlined, size: 60, color: AppColors.textHint),
          SizedBox(height: 12),
          Text('No blood requests yet', style: TextStyle(color: AppColors.textSecondary)),
        ]));
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: requests.length,
          itemBuilder: (_, i) {
            final r = requests[i];
            return Card(margin: const EdgeInsets.only(bottom: 10), child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(children: [
                Container(width: 52, height: 52, decoration: BoxDecoration(color: AppHelpers.bloodGroupColor(r.bloodGroup), shape: BoxShape.circle),
                  alignment: Alignment.center, child: Text(r.bloodGroup, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13))),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(r.requesterName, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  Text('${r.units} unit(s) • ${r.hospital}', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  Text('📍 ${r.location}', style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                  Text(AppHelpers.formatDate(r.requestedAt), style: const TextStyle(fontSize: 11, color: AppColors.textHint)),
                ])),
                Column(children: [
                  IconButton(onPressed: () => AppHelpers.showSnack(context, 'Calling ${r.requesterName}...'), icon: const Icon(Icons.phone, color: AppColors.success, size: 20)),
                  IconButton(onPressed: () { state.removeBloodRequest(r.id); AppHelpers.showSnack(context, 'Removed'); }, icon: const Icon(Icons.close, color: AppColors.error, size: 20)),
                ]),
              ]),
            ));
          },
        );
      },
    );
  }
}

class _RequestForm extends StatefulWidget {
  final VoidCallback onSubmitted;
  const _RequestForm({required this.onSubmitted});
  @override State<_RequestForm> createState() => _RequestFormState();
}

class _RequestFormState extends State<_RequestForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _hospitalCtrl = TextEditingController();
  String _bg = AppConstants.bloodGroups.first;
  String _div = AppConstants.divisions.first;
  int _units = 1;
  bool _saving = false;

  @override void dispose() { _nameCtrl.dispose(); _phoneCtrl.dispose(); _hospitalCtrl.dispose(); super.dispose(); }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    await Future.delayed(const Duration(milliseconds: 400));
    AppStateProvider.of(context).addBloodRequest(BloodRequestModel(
      id: AppHelpers.generateId(),
      requesterName: _nameCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
      bloodGroup: _bg,
      units: _units,
      hospital: _hospitalCtrl.text.trim(),
      location: _div,
      requestedAt: DateTime.now(),
    ));
    if (mounted) {
      setState(() => _saving = false);
      AppHelpers.showSnack(context, '✅ Request submitted!');
      _nameCtrl.clear(); _phoneCtrl.clear(); _hospitalCtrl.clear();
      Future.delayed(const Duration(milliseconds: 600), widget.onSubmitted);
    }
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(20),
    child: Form(key: _formKey, child: Column(children: [
      TextFormField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Your Name *', prefixIcon: Icon(Icons.person_outline)),
        validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null),
      const SizedBox(height: 14),
      TextFormField(controller: _phoneCtrl, keyboardType: TextInputType.phone, maxLength: 11,
        decoration: const InputDecoration(labelText: 'Phone *', prefixIcon: Icon(Icons.phone_outlined), counterText: ''),
        validator: (v) { if (v == null || v.isEmpty) return 'Required'; if (!AppHelpers.isValidBDPhone(v)) return 'Invalid'; return null; }),
      const SizedBox(height: 14),
      DropdownButtonFormField<String>(value: _bg, decoration: const InputDecoration(labelText: 'Blood Group *', prefixIcon: Icon(Icons.bloodtype_outlined)),
        items: AppConstants.bloodGroups.map((bg) => DropdownMenuItem(value: bg, child: Text(bg))).toList(),
        onChanged: (v) => setState(() => _bg = v!)),
      const SizedBox(height: 14),
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Units needed: $_units', style: const TextStyle(fontWeight: FontWeight.w600)),
        Slider(value: _units.toDouble(), min: 1, max: 10, divisions: 9, activeColor: AppColors.primary, label: '$_units unit(s)', onChanged: (v) => setState(() => _units = v.toInt())),
      ]),
      TextFormField(controller: _hospitalCtrl, decoration: const InputDecoration(labelText: 'Hospital Name', prefixIcon: Icon(Icons.local_hospital_outlined))),
      const SizedBox(height: 14),
      DropdownButtonFormField<String>(value: _div, decoration: const InputDecoration(labelText: 'Location', prefixIcon: Icon(Icons.location_on_outlined)),
        items: AppConstants.divisions.map((d) => DropdownMenuItem(value: d, child: Text(d))).toList(),
        onChanged: (v) => setState(() => _div = v!)),
      const SizedBox(height: 28),
      SizedBox(width: double.infinity, child: ElevatedButton(
        onPressed: _saving ? null : _submit,
        child: _saving ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) : const Text('Submit Blood Request'),
      )),
    ])),
  );
}
