import 'package:flutter/material.dart';

class PortfolioScreen extends StatelessWidget {
  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock portfolio data (replace later with backend API)
    final portfolioItems = [
      {
        "title": "Board Bonanza",
        "type": "Competition",
        "file": "Certificate.pdf",
        "status": "Verified"
      },
      {
        "title": "DevBattle Hackathon",
        "type": "Hackathon",
        "file": "DevBattle_Certificate.pdf",
        "status": "Pending"
      },
      {
        "title": "Workshop on AI",
        "type": "Workshop",
        "file": "AI_Workshop.jpg",
        "status": "Verified"
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("My Portfolio")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: portfolioItems.length,
        itemBuilder: (context, index) {
          final item = portfolioItems[index];
          return _portfolioCard(
            context,
            item["title"]!,
            item["type"]!,
            item["file"]!,
            item["status"]!,
          );
        },
      ),
    );
  }

  Widget _portfolioCard(
      BuildContext context, String title, String type, String file, String status) {
    Color statusColor =
        status == "Verified" ? Colors.green : Colors.orange;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: ListTile(
        leading: const Icon(Icons.folder, color: Colors.blue, size: 40),
        title: Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        subtitle: Text("$type\n$file\nStatus: $status",
            style: TextStyle(color: statusColor)),
        isThreeLine: true,
        trailing: IconButton(
          icon: const Icon(Icons.open_in_new),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Opening $file (mocked)")),
            );
          },
        ),
      ),
    );
  }
}
