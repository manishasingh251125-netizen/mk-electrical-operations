import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  static const modules = [
    ('Sites', Icons.business, 'Project locations'),
    ('Tasks', Icons.task_alt, 'Assigned work'),
    ('Employees', Icons.people_alt, 'Team management'),
    ('Materials', Icons.inventory_2, 'Stock & usage'),
    ('Tools', Icons.handyman, 'Tool custody'),
    ('BOQ & Surveys', Icons.assignment, 'Room quantities'),
    ('Attendance', Icons.fact_check, 'Attendance records'),
    ('Live Tracking', Icons.location_on, 'Field location'),
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('MK Electricals'), actions: [IconButton(onPressed: () => Navigator.of(context).pop(), icon: const Icon(Icons.logout), tooltip: 'Log out')]),
    body: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Good day 👋', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
      const Text('Your field operations at a glance', style: TextStyle(color: Colors.black54)),
      const SizedBox(height: 16),
      Card(color: AppTheme.navy, child: const Padding(padding: EdgeInsets.all(18), child: Row(children: [Icon(Icons.bolt, color: AppTheme.gold, size: 38), SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('MK ELECTRICALS', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), Text('Operations workspace', style: TextStyle(color: Colors.white70))]))]))),
      const SizedBox(height: 12),
      Expanded(child: GridView.builder(gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.12), itemCount: modules.length, itemBuilder: (context, i) { final m=modules[i]; return Card(child: InkWell(borderRadius: BorderRadius.circular(16), onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${m.$1} module is being built.'))), child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [Icon(m.$2, color: AppTheme.navy, size: 30), const SizedBox(height: 10), Text(m.$1, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), Text(m.$3, style: const TextStyle(fontSize: 12, color: Colors.black54))])))); })),
    ])),
  );
}