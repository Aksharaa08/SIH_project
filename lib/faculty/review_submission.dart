import 'package:flutter/material.dart';

class ReviewSubmissionScreen extends StatelessWidget {
  const ReviewSubmissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data (later replaced by backend)
    final submissions = [
      {
        "title": "Board Bonanza",
        "student": "Sathya A",
        "date": "23 Sept 2025",
        "status": "Pending"
      },
      {
        "title": "DevBattle",
        "student": "Aksharaa UA",
        "date": "28 Sept 2025",
        "status": "Pending"
      },
      {
        "title": "HackOverflow",
        "student": "Deepa A",
        "date": "5 Oct 2025",
        "status": "Pending"
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Review Submissions")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: submissions.length,
        itemBuilder: (context, index) {
          final sub = submissions[index];
          return _submissionCard(
            context,
            sub["title"]!,
            sub["student"]!,
            sub["date"]!,
            sub["status"]!,
          );
        },
      ),
    );
  }

  Widget _submissionCard(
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
                style: const TextStyle(color: Colors.orange)),
            const SizedBox(height: 10),

            // Approve / Reject buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton.icon(
                  icon: const Icon(Icons.close, color: Colors.red),
                  label: const Text("Reject"),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("$title rejected")),
                    );
                  },
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  icon: const Icon(Icons.check, color: Colors.white),
                  label: const Text("Approve"),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("$title approved ✅")),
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
