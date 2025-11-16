import 'package:flutter/material.dart';

class ApprovalsScreen extends StatelessWidget {
  const ApprovalsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock approved data
    final approvedActivities = [
      {
        "title": "Board Bonanza",
        "student": "Sathya A",
        "date": "23 Sept 2025",
        "status": "Approved"
      },
      {
        "title": "DevBattle",
        "student": "Aksharaa UA",
        "date": "28 Sept 2025",
        "status": "Approved"
      },
      {
        "title": "HackOverflow",
        "student": "Deepa A",
        "date": "5 Oct 2025",
        "status": "Approved"
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Final Approvals")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: approvedActivities.length,
        itemBuilder: (context, index) {
          final act = approvedActivities[index];
          return _approvalCard(
            context,
            act["title"]!,
            act["student"]!,
            act["date"]!,
            act["status"]!,
          );
        },
      ),
    );
  }

  Widget _approvalCard(
      BuildContext context, String title, String student, String date, String status) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 5),
            Text("Student: $student"),
            Text("Date: $date"),
            Text("Status: $status",
                style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            // Final Approve button
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton.icon(
                  icon: const Icon(Icons.verified, color: Colors.white),
                  label: const Text("Finalize"),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("$title finalized ✅")),
                    );
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
