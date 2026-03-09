import 'package:flutter/material.dart';
import '../../core/helpers.dart';
import '../../providers/app_state.dart';
import '../themes/app_colors.dart';

class HospitalMapScreen extends StatefulWidget {
  const HospitalMapScreen({super.key});
  @override State<HospitalMapScreen> createState() => _State();
}

class _State extends State<HospitalMapScreen> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final hospitals = AppStateProvider.of(context).hospitals;
    return Scaffold(
      appBar: AppBar(title: const Text('🏥 Hospital Map')),
      body: Column(children: [
        // Map placeholder
        Container(
          height: 260, width: double.infinity, color: const Color(0xFFE8F5E9),
          child: Stack(children: [
            CustomPaint(size: const Size(double.infinity, 260), painter: _MapPainter()),
            ...List.generate(hospitals.length, (i) {
              final positions = [const Offset(0.45,0.55), const Offset(0.35,0.40), const Offset(0.62,0.30), const Offset(0.70,0.72), const Offset(0.25,0.65)];
              final pos = i < positions.length ? positions[i] : Offset(0.3 + i * 0.1, 0.5);
              return Positioned(
                left: MediaQuery.of(context).size.width * pos.dx - 14,
                top: 260 * pos.dy - 20,
                child: GestureDetector(
                  onTap: () => setState(() => _selectedIndex = i),
                  child: Icon(Icons.location_on, color: _selectedIndex == i ? AppColors.primary : AppColors.info, size: _selectedIndex == i ? 34 : 28),
                ),
              );
            }),
            const Positioned(bottom: 8, right: 12, child: Text('📍 Bangladesh • Dummy Map', style: TextStyle(fontSize: 10, color: AppColors.textSecondary))),
            if (_selectedIndex != null)
              Positioned(top: 10, left: 10, right: 10, child: Card(child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(children: [
                  const Icon(Icons.local_hospital, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(hospitals[_selectedIndex!].name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                    Text(hospitals[_selectedIndex!].phone, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                  ])),
                  IconButton(icon: const Icon(Icons.phone, color: AppColors.success, size: 20), onPressed: () => AppHelpers.showSnack(context, 'Calling...')),
                  IconButton(icon: const Icon(Icons.close, size: 16), onPressed: () => setState(() => _selectedIndex = null)),
                ]),
              ))),
          ]),
        ),
        Expanded(child: ListView.builder(
          padding: const EdgeInsets.all(14),
          itemCount: hospitals.length,
          itemBuilder: (_, i) {
            final h = hospitals[i];
            return Card(margin: const EdgeInsets.only(bottom: 8), child: ListTile(
              onTap: () => setState(() => _selectedIndex = i),
              leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.08), borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.local_hospital_outlined, color: AppColors.primary, size: 22)),
              title: Text(h.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
              subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('📞 ${h.phone}', style: const TextStyle(fontSize: 11)),
                Text('📍 ${h.address}', style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                Wrap(spacing: 4, children: h.services.take(3).map((s) => Chip(label: Text(s, style: const TextStyle(fontSize: 9)), visualDensity: VisualDensity.compact, padding: EdgeInsets.zero, backgroundColor: AppColors.info.withOpacity(0.1), side: BorderSide.none)).toList()),
              ]),
              trailing: IconButton(icon: const Icon(Icons.phone, color: AppColors.success, size: 20), onPressed: () => AppHelpers.showSnack(context, 'Calling ${h.name}...')),
            ));
          },
        )),
      ]),
    );
  }
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()..color = Colors.green.withOpacity(0.12)..strokeWidth = 1;
    for (double y = 0; y < size.height; y += 40) canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    for (double x = 0; x < size.width; x += 40) canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    final river = Paint()..color = Colors.blue.withOpacity(0.2)..strokeWidth = 6..style = PaintingStyle.stroke;
    final path = Path()..moveTo(0, size.height * 0.6)..quadraticBezierTo(size.width * 0.4, size.height * 0.4, size.width * 0.7, size.height * 0.65)..quadraticBezierTo(size.width * 0.85, size.height * 0.75, size.width, size.height * 0.7);
    canvas.drawPath(path, river);
  }
  @override bool shouldRepaint(_) => false;
}
