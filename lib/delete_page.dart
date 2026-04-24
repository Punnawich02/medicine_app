import 'package:flutter/material.dart';

class DeletePage extends StatelessWidget {
  const DeletePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ลบข้อมูล")),
      body: const Center(
        child: Text("หน้าลบข้อมูลในบอร์ด"),
      ),
    );
  }
}