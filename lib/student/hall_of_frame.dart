import 'package:flutter/material.dart';

class Leader {
  final int rank;
  final String name;
  final String dept;
  final double score;
  const Leader({
    required this.rank,
    required this.name,
    required this.dept,
    required this.score,
  });
}

class HallOfFameScreen extends StatelessWidget {
  const HallOfFameScreen({super.key});

  static const List<Leader> leaders = <Leader>[
    Leader(rank: 1, name: 'Aksharaa UA', dept: 'AI & DS', score: 9.1),
    Leader(rank: 2, name: 'Sathya',      dept: 'CSE',     score: 8.7),
    Leader(rank: 3, name: 'Deepa A',     dept: 'IT',      score: 8.4),
    Leader(rank: 4, name: 'Anjali M',    dept: 'ECE',     score: 8.0),
    Leader(rank: 5, name: 'Rahul S',     dept: 'MECH',    score: 7.9),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hall of Fame')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: leaders.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final l = leaders[index];
          return _leaderCard(l);
        },
      ),
    );
  }

  Widget _leaderCard(Leader l) {
    final Color chipColor = switch (l.rank) {
      1 => Colors.amber,      // gold
      2 => Colors.grey,       // silver
      3 => Colors.brown,      // bronze
      _ => Colors.blueGrey,
    };

    final IconData rankIcon = l.rank <= 3 ? Icons.emoji_events : Icons.military_tech;

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: chipColor,
          child: Text('${l.rank}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
        title: Text(l.name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text('Dept: ${l.dept}'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(rankIcon, color: chipColor, size: 20),
            const SizedBox(height: 4),
            Text('AIS ${l.score.toStringAsFixed(1)}',
                style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
