import 'package:flutter/material.dart';
import '../../core/helpers.dart';
import '../../data/models/emergency_contact.dart';
import '../../providers/app_state.dart';
import '../themes/app_colors.dart';
import '../widgets/emergency_contact_card.dart';

class EmergencyContactsScreen extends StatelessWidget {
  const EmergencyContactsScreen({super.key});

  void _showDialog(BuildContext context, {EmergencyContactModel? existing}) {
    final state = AppStateProvider.of(context);
    final nameCtrl  = TextEditingController(text: existing?.name ?? '');
    final phoneCtrl = TextEditingController(text: existing?.phone ?? '');
    final relCtrl   = TextEditingController(text: existing?.relation ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom + 20, left: 20, right: 20, top: 20),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(existing == null ? 'Add Contact' : 'Edit Contact', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name', prefixIcon: Icon(Icons.person_outline))),
          const SizedBox(height: 12),
          TextField(controller: phoneCtrl, keyboardType: TextInputType.phone, maxLength: 11, decoration: const InputDecoration(labelText: 'Phone', prefixIcon: Icon(Icons.phone_outlined), counterText: '')),
          const SizedBox(height: 12),
          TextField(controller: relCtrl, decoration: const InputDecoration(labelText: 'Relation', prefixIcon: Icon(Icons.people_outline))),
          const SizedBox(height: 20),
          SizedBox(width: double.infinity, child: ElevatedButton(
            onPressed: () {
              if (nameCtrl.text.trim().isEmpty || phoneCtrl.text.trim().isEmpty) { AppHelpers.showSnack(context, 'Name and phone required', isError: true); return; }
              if (existing == null) {
                state.addContact(EmergencyContactModel(id: AppHelpers.generateId(), name: nameCtrl.text.trim(), phone: phoneCtrl.text.trim(), relation: relCtrl.text.trim()));
                AppHelpers.showSnack(context, '✅ Contact added');
              } else {
                state.updateContact(existing.copyWith(name: nameCtrl.text.trim(), phone: phoneCtrl.text.trim(), relation: relCtrl.text.trim()));
                AppHelpers.showSnack(context, '✅ Contact updated');
              }
              Navigator.of(context).pop();
            },
            child: Text(existing == null ? 'Add Contact' : 'Save Changes'),
          )),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateProvider.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('📞 Emergency Contacts')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showDialog(context),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Contact', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
      ),
      body: Column(children: [
        Container(margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: AppColors.error.withOpacity(0.06), borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.error.withOpacity(0.2))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Row(children: [Icon(Icons.emergency, color: AppColors.error, size: 16), SizedBox(width: 6), Text('Bangladesh Emergency Numbers', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.error, fontSize: 13))]),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 6, children: const [_NChip('Police: 999'), _NChip('Ambulance: 199'), _NChip('Fire: 102'), _NChip('Helpline: 16000')]),
          ])),
        Expanded(child: ListenableBuilder(
          listenable: state,
          builder: (context, _) {
            final contacts = state.contacts;
            if (contacts.isEmpty) return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(Icons.contacts_outlined, size: 60, color: AppColors.textHint),
              const SizedBox(height: 12),
              const Text('No personal contacts added'),
              const SizedBox(height: 8),
              ElevatedButton(onPressed: () => _showDialog(context), child: const Text('Add First Contact')),
            ]));
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
              itemCount: contacts.length,
              itemBuilder: (_, i) => EmergencyContactCard(
                contact: contacts[i],
                onCall: () => AppHelpers.showSnack(context, 'Calling ${contacts[i].name}...'),
                onEdit: () => _showDialog(context, existing: contacts[i]),
                onDelete: () { state.removeContact(contacts[i].id); AppHelpers.showSnack(context, 'Contact removed'); },
              ),
            );
          },
        )),
      ]),
    );
  }
}

class _NChip extends StatelessWidget {
  final String label;
  const _NChip(this.label);
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(color: AppColors.error.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
    child: Text(label, style: const TextStyle(color: AppColors.error, fontSize: 11, fontWeight: FontWeight.w600)),
  );
}
