import 'package:flutter/material.dart';
import 'course_details_page.dart'; // استدعاء صفحة تفاصيل المادة

class SubjectsPage extends StatelessWidget {
  final String yearName;
  final String branchName;

  const SubjectsPage({super.key, required this.yearName, required this.branchName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("$branchName - $yearName"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "اختر المادة",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 20),

          // 🔥 مادة رياضيات
          Card(
            child: ListTile(
              title: const Text("رياضيات", textAlign: TextAlign.right),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CourseDetailsPage(
                      subjectName: "رياضيات",
                      yearName: yearName,
                      branchName: branchName,
                    ),
                  ),
                );
              },
            ),
          ),

          // 🔥 مادة برمجة
          Card(
            child: ListTile(
              title: const Text("برمجة", textAlign: TextAlign.right),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CourseDetailsPage(
                      subjectName: "برمجة",
                      yearName: yearName,
                      branchName: branchName,
                    ),
                  ),
                );
              },
            ),
          ),

          // 🔥 مادة شبكات
          Card(
            child: ListTile(
              title: const Text("شبكات", textAlign: TextAlign.right),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CourseDetailsPage(
                      subjectName: "شبكات",
                      yearName: yearName,
                      branchName: branchName,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
