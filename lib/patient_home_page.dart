import 'package:flutter/material.dart';

import 'schedule_page.dart';
import 'history_page.dart';

class PatientHomePage extends StatelessWidget {
  const PatientHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ผู้ป่วย')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            MenuButton(
              text: 'ตารางแสดงเวลากินยา',
              icon: Icons.calendar_month,
              page: const SchedulePage(),
            ),

            const SizedBox(height: 15),

            MenuButton(
              text: 'ประวัติการกินยา',
              icon: Icons.history,
              page: const HistoryPage(),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final Widget page;

  const MenuButton({
    super.key,
    required this.text,
    required this.icon,
    required this.page,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.green, width: 2),
        ),
        child: Row(
          children: [
            Icon(icon, size: 40),
            const SizedBox(width: 20),
            Text(text),
          ],
        ),
      ),
    );
  }
}
