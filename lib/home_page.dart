import 'package:flutter/material.dart';
import 'academic_years_page.dart'; // استدعاء صفحة السنوات

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Coursesy"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "اختر الفرع",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            textAlign: TextAlign.right,
          ),
          const SizedBox(height: 20),

          // 🔥 فرع الهندسة المعلوماتية
          Card(
            child: ListTile(
              title: const Text("الهندسة المعلوماتية", textAlign: TextAlign.right),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AcademicYearsPage(
                      branchName: "الهندسة المعلوماتية",
                    ),
                  ),
                );
              },
            ),
          ),

          // 🔥 فرع الحقوق
          Card(
            child: ListTile(
              title: const Text("الحقوق", textAlign: TextAlign.right),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AcademicYearsPage(
                      branchName: "الحقوق",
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
