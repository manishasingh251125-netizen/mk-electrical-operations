import 'package:flutter/material.dart';

void main() => runApp(const MKElectricalsApp());

class MKElectricalsApp extends StatelessWidget {
  const MKElectricalsApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(title: 'MK Electricals', debugShowCheckedModeBanner: false, theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF123B67)), useMaterial3: true), home: const OperationsHome());
}

class OperationsHome extends StatelessWidget {
  const OperationsHome({super.key});
  @override
  Widget build(BuildContext context) {
    final modules = [
      ('Sites', Icons.business, 'Manage active projects and sites'),
      ('Tasks', Icons.task_alt, 'Assign and track field work'),
      ('Employees', Icons.people_alt, 'Team and employee workspace'),
      ('Materials', Icons.inventory_2, 'Material issue and usage'),
      ('Tools', Icons.handyman, 'Tool custody and tracking'),
      ('BOQ & Surveys', Icons.assignment, 'Room surveys and quantities'),
      ('Attendance', Icons.fact_check, 'Attendance and field location'),
      ('Live Tracking', Icons.location_on, 'Field location map'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('MK Electricals'), backgroundColor: const Color(0xFF123B67), foregroundColor: Colors.white),
      body: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Operations', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6), const Text('Field operations workspace', style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 18),
        Expanded(child: GridView.builder(gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.15), itemCount: modules.length, itemBuilder: (context, index) {
          final m = modules[index];
          return Card(child: InkWell(borderRadius: BorderRadius.circular(12), onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m.$1 + ' module is next to build'))), child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [Icon(m.$2, size: 32, color: const Color(0xFF123B67)), const SizedBox(height: 10), Text(m.$1, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), const SizedBox(height: 4), Text(m.$3, style: const TextStyle(fontSize: 12, color: Colors.black54))]))));
        })),
      ])),
    );
  }
}
