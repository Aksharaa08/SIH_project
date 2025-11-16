import 'package:flutter/material.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock achievement data (later replaced with backend API)
    final achievements = [
      {
        "title": "Board Bonanza",
        "org": "IIT Kanpur",
        "outcome": "Participation",
        "date": "23 Sept 2025"
      },
      {
        "title": "DevBattle",
        "org": "Amirtha School of Engg",
        "outcome": "Winner",
        "date": "28 Sept 2025"
      },
      {
        "title": "HackOverflow",
        "org": "NIT Trichy",
        "outcome": "Runner-up",
        "date": "5 Oct 2025"
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Achievements")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: achievements.length,
        itemBuilder: (context, index) {
          final achievement = achievements[index];
          return _achievementCard(
            context,
            achievement["title"]!,
            achievement["org"]!,
            achievement["outcome"]!,
            achievement["date"]!,
          );
        },
      ),
    );
  }

  Widget _achievementCard(
    BuildContext context,
    String title,
    String org,
    String outcome,
    String date,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: ListTile(
        leading: const Icon(Icons.emoji_events, color: Colors.orange, size: 32),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text("$org – $outcome\n$date"),
        isThreeLine: true,
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // ✅ Fixed: use ScaffoldMessenger, not Scaffold.of
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Clicked $title")),
          );
        },
      ),
    );
  }
}
