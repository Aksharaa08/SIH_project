import 'package:flutter/material.dart';

class AddPrePlacementScreen extends StatelessWidget {
  const AddPrePlacementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Pre-Placement Activity")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: "Activity Title *",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: "Company / Organizer *",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: "Date",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Pre-Placement submitted ✅")),
                );
              },
              icon: const Icon(Icons.upload),
              label: const Text("Submit for Review"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
