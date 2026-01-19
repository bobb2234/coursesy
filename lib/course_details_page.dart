import 'package:flutter/material.dart';

class CourseDetailsPage extends StatelessWidget {
  final String subjectName;
  final String yearName;
  final String branchName;

  const CourseDetailsPage({
    super.key,
    required this.subjectName,
    required this.yearName,
    required this.branchName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("$subjectName - $yearName"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            "تفاصيل مادة $subjectName",
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              title: const Text("📘 محاضرات PDF", textAlign: TextAlign.right),
              onTap: () {
                // هون منضيف منطق فتح ملفات PDF
              },
            ),
          ),
          Card(
            child: ListTile(
              title: const Text("🎥 فيديوهات تعليمية", textAlign: TextAlign.right),
              onTap: () {
                // هون منضيف منطق فتح الفيديوهات
              },
            ),
          ),
          Card(
            child: ListTile(
              title: const Text("📂 ملفات إضافية", textAlign: TextAlign.right),
              onTap: () {
                // هون منضيف منطق فتح الملفات الإضافية
              },
            ),
          ),
        ],
      ),
    );
  }
}
