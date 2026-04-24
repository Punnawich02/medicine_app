import 'package:flutter/material.dart';

import 'alarm_page.dart';
import 'schedule_page.dart';
import 'history_page.dart';
import 'delete_page.dart';
import 'patient_Home_page.dart';
import 'patient_info_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RolePage(),
    );
  }
}

// ================= ROLE PAGE =================

class RolePage extends StatelessWidget {
  const RolePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 30),

              const Text(
                'Electronic Pill Dispenser',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 40),

              // ===== หมอ / ผู้ดูแล =====
              RoleButton(
                text: 'หมอ / แพทย์ / ผู้ดูแล',
                icon: Icons.medical_services,
                page: const AdminPage(),
              ),

              const SizedBox(height: 20),

              // ===== ผู้ป่วย (ไปหน้าใหม่ 2 เมนู) =====
              RoleButton(
                text: 'ผู้ป่วย',
                icon: Icons.person,
                page: const PatientHomePage(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= ROLE BUTTON =================

class RoleButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final Widget page;

  const RoleButton({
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
            Text(
              text,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= ADMIN PAGE =================

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('บทบาท หมอ / แพทย์ / ผู้ดูแล')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            MenuButton(
              text: 'ข้อมูลผู้ป่วย',
              icon: Icons.people,
              page: const PatientInfoPage(), // ✅ ถูกต้อง
            ),
            const SizedBox(height: 15),

            MenuButton(
              text: 'ตั้งเวลาเตือนกินยา',
              icon: Icons.access_alarm,
              page: const AlarmPage(),
            ),
            const SizedBox(height: 15),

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
            const SizedBox(height: 15),

            MenuButton(
              text: 'ลบข้อมูล',
              icon: Icons.delete,
              color: Colors.red,
              page: const DeletePage(),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= MENU BUTTON =================

class MenuButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final Widget page;
  final Color color;

  const MenuButton({
    super.key,
    required this.text,
    required this.icon,
    required this.page,
    this.color = Colors.green,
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
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 18,
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= 👇 IMPORTANT PART =================
// ผู้ป่วย = มีแค่ 2 เมนู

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
