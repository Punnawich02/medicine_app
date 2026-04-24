import 'package:flutter/material.dart';

class PatientInfoPage extends StatelessWidget {
  const PatientInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ข้อมูลผู้ป่วย')),
      body: const Center(child: Text('หน้าแสดงข้อมูลผู้ป่วย')),
    );
  }
}
