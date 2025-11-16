import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

// Auth
import 'auth/welcome_screen.dart';
import 'auth/login_screen.dart';
import 'auth/profile_screen.dart';

// Student
import 'student/student_dashboard.dart';
import 'student/add_competition.dart';
import 'student/achievements.dart';
import 'student/portfolio.dart';
// import 'student/hall_of_fame.dart'; // ❌ removed to avoid error
import 'student/activity_submission.dart';

// Faculty
import 'faculty/faculty_dashboard.dart';
import 'faculty/review_submission.dart';
import 'faculty/insights.dart';
import 'faculty/approvals.dart';

// Shared
import 'shared/app_theme.dart';
import 'custom_plugin.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true,
      backgroundColor: Colors.white,
      tools: const [
        ...DevicePreview.defaultTools,
        CustomPlugin(),
      ],
      builder: (context) => const CPSAMApp(),
    ),
  );
}

class CPSAMApp extends StatelessWidget {
  const CPSAMApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CPSAM',
      debugShowCheckedModeBanner: false,

      // DevicePreview setup
      useInheritedMediaQuery: true,
      builder: DevicePreview.appBuilder,
      locale: DevicePreview.locale(context),

      theme: appTheme,

      initialRoute: '/',
      routes: {
        // ---------------- Auth ----------------
        '/': (context) => const WelcomeScreen(),
        '/login': (context) => const LoginScreen(),
        '/profile': (context) => const ProfileScreen(),

        // ---------------- Student ----------------
        '/student': (context) => const StudentDashboard(),
        '/student/add_competition': (context) => const AddCompetitionScreen(),
        '/student/achievements': (context) => const AchievementsScreen(),
        '/student/portfolio': (context) => const PortfolioScreen(),
        '/student/hall_of_fame': (context) => const HallOfFameScreen(), // ✅ placeholder
        '/student/activity_submission': (context) =>
            const ActivitySubmissionScreen(),

        // ---------------- Faculty ----------------
        '/faculty': (context) => const FacultyDashboard(),
        '/faculty/review': (context) => const ReviewSubmissionScreen(),
        '/faculty/insights': (context) => const InsightsScreen(),
        '/faculty/approvals': (context) => const ApprovalsScreen(),
      },
    );
  }
}

/// ✅ Temporary placeholder for Hall of Fame
class HallOfFameScreen extends StatelessWidget {
  const HallOfFameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hall of Fame")),
      body: const Center(
        child: Text(
          "Hall of Fame Screen coming soon...",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
