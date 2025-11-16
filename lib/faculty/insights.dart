import 'package:flutter/material.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Insights")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quick Stats
            Row(
              children: [
                Expanded(child: _statCard("Total Activities", "76")),
                Expanded(child: _statCard("Avg AIS Score", "7.8")),
              ],
            ),
            const SizedBox(height: 20),

            // Activity Distribution (using progress bars)
            const Text(
              "Activity Distribution",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _progressBar("Competitions", 0.4, Colors.blue),
            _progressBar("Workshops", 0.3, Colors.green),
            _progressBar("Hackathons", 0.2, Colors.orange),
            _progressBar("Other", 0.1, Colors.purple),
            const SizedBox(height: 20),

            // AIS Score Trend (Mock using custom bars)
            const Text(
              "AIS Score Trend",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            _trendRow("Sem 1", 6.5),
            _trendRow("Sem 2", 7.2),
            _trendRow("Sem 3", 7.8),
            _trendRow("Sem 4", 8.1),
          ],
        ),
      ),
    );
  }

  // ------------------ Widgets ------------------

  Widget _statCard(String label, String value) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(label),
          ],
        ),
      ),
    );
  }

  Widget _progressBar(String label, double value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          const SizedBox(height: 5),
          LinearProgressIndicator(
            value: value,
            color: color,
            backgroundColor: Colors.grey.shade300,
            minHeight: 10,
            borderRadius: BorderRadius.circular(5),
          ),
        ],
      ),
    );
  }

  Widget _trendRow(String sem, double score) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: Text(sem, style: const TextStyle(fontWeight: FontWeight.bold)),
        title: LinearProgressIndicator(
          value: score / 10, // scale 0–10 to 0–1
          color: Colors.yellow.shade700,
          backgroundColor: Colors.grey.shade300,
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
        trailing: Text(score.toString(),
            style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
