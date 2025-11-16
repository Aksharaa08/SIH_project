import 'package:flutter/material.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.pushNamed(context, '/settings'); // Future settings screen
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
                  backgroundImage: AssetImage("assets/profile.png"), 
                  // CHANGE HERE: put your own profile image in assets
                ),
                title: const Text("Aksharaa UA"), // CHANGE HERE: Student Name
                subtitle: const Text(
                  "AI & DS | 2nd Year\naksharaa@example.com", 
                  // CHANGE HERE: Dept, Year, Email
                ),
                trailing: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/profile'); // goes to ProfileScreen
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
                _statCard("Activities", "16"),     // CHANGE HERE: dynamic count
                _statCard("AIS Score", "7.29"),    // CHANGE HERE: AIS value
                _statCard("Attendance", "96%"),    // CHANGE HERE: Attendance %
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
                _linkButton(context, "Competitions", Icons.emoji_events, '/student/add_competition'),
                _linkButton(context, "Workshops", Icons.school, '/student/add_workshop'),
                _linkButton(context, "Courses", Icons.book, '/student/add_course'),
                _linkButton(context, "Projects", Icons.work, '/student/add_project'),
                _linkButton(context, "Pre-Placement", Icons.business_center, '/student/add_preplacement'),
              ],
            ),
            const SizedBox(height: 24),

            // ---------------- Sections ----------------
            _sectionBox(
              context,
              title: "Competitions",
              route: '/student/add_competition',
              items: const [
                {"title": "Board Bonanza", "org": "IIT Kanpur", "date": "Sep 23, 2025"}, // CHANGE HERE
                {"title": "DevBattle", "org": "Amirtha SoE", "date": "Sep 28, 2025"},    // CHANGE HERE
              ],
            ),
            const SizedBox(height: 24),

            _sectionBox(
              context,
              title: "Workshops / Conferences",
              route: '/student/add_workshop',
              items: const [
                {"title": "AI Workshop", "org": "IIT Madras", "date": "Aug 10, 2025"},   // CHANGE HERE
              ],
            ),
            const SizedBox(height: 24),

            _sectionBox(
              context,
              title: "Courses",
              route: '/student/add_course',
              items: const [
                {"title": "NPTEL Data Science", "org": "NPTEL", "date": "Jul 2025"},     // CHANGE HERE
              ],
            ),
            const SizedBox(height: 24),

            _sectionBox(
              context,
              title: "Projects",
              route: '/student/add_project',
              items: const [
                {"title": "CPSAM Mobile App", "org": "MCET", "date": "Sep 2025"},        // CHANGE HERE
              ],
            ),
            const SizedBox(height: 24),

            _sectionBox(
              context,
              title: "Pre-Placement",
              route: '/student/add_preplacement',
              items: const [
                {"title": "Mock Interview", "org": "TCS", "date": "Oct 2025"},           // CHANGE HERE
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
            // Title + Add button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                TextButton.icon(
                  onPressed: () => Navigator.pushNamed(context, route),
                  icon: const Icon(Icons.add),
                  label: const Text("Add"),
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
                          subtitle: Text("${item["org"]} • ${item["date"]}"),
                        ))
                    .toList(),
              ),
          ],
        ),
      ),
    );
  }
}
