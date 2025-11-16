import 'package:flutter/material.dart';

class FacultyDashboard extends StatelessWidget {
  const FacultyDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Faculty Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.pushNamed(context, '/settings'); // future settings screen
            },
          ),
        ],
      ),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------------- Profile Card ----------------
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const CircleAvatar(
                  radius: 28,
                  backgroundImage: AssetImage("assets/faculty.png"), 
                  // CHANGE HERE: add faculty profile image
                ),
                title: const Text("Dr. XXXXXX"), // CHANGE HERE: Faculty Name
                subtitle: const Text(
                  "AI & DS | Faculty\nXXXXxx@example.com", 
                  // CHANGE HERE: Dept + Email
                ),
                trailing: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/profile'); // Faculty profile edit
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow.shade700,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Edit"),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // ---------------- Stats ----------------
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _statCard("Pending", "12"),        // CHANGE HERE
                _statCard("Reviewed", "48"),       // CHANGE HERE
                _statCard("Insights Score", "92"), // CHANGE HERE
              ],
            ),
            const SizedBox(height: 24),

            // ---------------- Quick Actions ----------------
            const Text(
              "Quick Actions",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _linkButton(context, "Review Submissions", Icons.assignment, '/faculty/review'),
                _linkButton(context, "Approvals", Icons.verified, '/faculty/approvals'),
                _linkButton(context, "Insights", Icons.analytics, '/faculty/insights'),
              ],
            ),
            const SizedBox(height: 24),

            // ---------------- Section: Pending Submissions ----------------
            _sectionBox(
              context,
              title: "Pending Submissions",
              route: '/faculty/review',
              items: const [
                {"title": "AI Workshop Certificate", "student": "Aksharaa UA", "date": "Sep 2025"},
                {"title": "DevBattle Hackathon", "student": "Deepa A", "date": "Sep 2025"},
              ],
            ),
            const SizedBox(height: 24),

            // ---------------- Section: Reviewed ----------------
            _sectionBox(
              context,
              title: "Reviewed Submissions",
              route: '/faculty/approvals',
              items: const [
                {"title": "NPTEL Data Science", "student": "Rahul S", "date": "Jul 2025"},
                {"title": "Board Bonanza", "student": "Sathya M", "date": "Aug 2025"},
              ],
            ),
            const SizedBox(height: 24),

            // ---------------- Section: Insights ----------------
            _sectionBox(
              context,
              title: "Insights",
              route: '/faculty/insights',
              items: const [
                {"title": "Most Active Dept", "student": "AI & DS", "date": "Aug 2025"},
                {"title": "Top Performer", "student": "Anjali M", "date": "Sep 2025"},
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  // ---------------- Widgets ----------------

  Widget _statCard(String title, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.yellow.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(title, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _linkButton(BuildContext context, String label, IconData icon, String route) {
    return ElevatedButton.icon(
      onPressed: () => Navigator.pushNamed(context, route),
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.yellow.shade700,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _sectionBox(BuildContext context,
      {required String title, required String route, required List<Map<String, String>> items}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Title + Button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                TextButton.icon(
                  onPressed: () => Navigator.pushNamed(context, route),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text("View"),
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.yellow.shade700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Items
            if (items.isEmpty)
              const Text("No records yet")
            else
              Column(
                children: items
                    .map((item) => ListTile(
                          leading: const Icon(Icons.check_circle, color: Colors.green),
                          title: Text(item["title"]!),
                          subtitle: Text("${item["student"]} • ${item["date"]}"),
                        ))
                    .toList(),
              ),
          ],
        ),
      ),
    );
  }
}
