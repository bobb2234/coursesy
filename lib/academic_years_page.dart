import 'package:flutter/material.dart';
import 'subjects_page.dart'; // استدعاء صفحة المواد

class AcademicYearsPage extends StatelessWidget {
  final String branchName; // اسم الفرع

  const AcademicYearsPage({super.key, required this.branchName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(branchName),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "اختر السنة الدراسية",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 20),

          // 🔥 السنة الأولى
          Card(
            child: ListTile(
              title: const Text("السنة الأولى", textAlign: TextAlign.right),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SubjectsPage(
                      yearName: "السنة الأولى",
                      branchName: branchName,
                    ),
                  ),
                );
              },
            ),
          ),

          // 🔥 السنة الثانية
          Card(
            child: ListTile(
              title: const Text("السنة الثانية", textAlign: TextAlign.right),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SubjectsPage(
                      yearName: "السنة الثانية",
                      branchName: branchName,
                    ),
                  ),
                );
              },
            ),
          ),

          // 🔥 السنة الثالثة
          Card(
            child: ListTile(
              title: const Text("السنة الثالثة", textAlign: TextAlign.right),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SubjectsPage(
                      yearName: "السنة الثالثة",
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
