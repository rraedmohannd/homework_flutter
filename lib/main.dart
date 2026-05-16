import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Dashboard',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color darkNavy = Color(0xFF07111F);
  static const Color blue = Color(0xFF2563EB);
  static const Color purple = Color(0xFF7C3AED);
  static const Color teal = Color(0xFF14B8A6);
  static const Color orange = Color(0xFFF97316);
  static const Color red = Color(0xFFEF4444);
  static const Color pageBg = Color(0xFFF5F7FB);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pageBg,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: darkNavy,
        foregroundColor: Colors.white,
        title: const Text(
          "Smart Dashboard",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.6,
          ),
        ),
      ),

      drawer: Drawer(
        backgroundColor: pageBg,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    darkNavy,
                    blue,
                    purple,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.25),
                    ),
                  ),
                  child: const Text(
                    "Student Menu",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.dashboard_rounded, color: blue),
              title: Text(
                "Dashboard",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.school_rounded, color: purple),
              title: Text(
                "Academic",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.person_rounded, color: teal),
              title: Text(
                "Personal",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.app_registration_rounded, color: orange),
              title: Text(
                "Registration",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const ListTile(
              leading: Icon(Icons.payments_rounded, color: red),
              title: Text(
                "Finance",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF5F7FB),
              Color(0xFFEFF6FF),
              Color(0xFFF3E8FF),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              height: 230,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: darkNavy.withValues(alpha: 0.24),
                    blurRadius: 28,
                    offset: const Offset(0, 14),
                  ),
                ],
                image: const DecorationImage(
                  image: NetworkImage(
                    "https://images.unsplash.com/photo-1523050854058-8df90110c9f1",
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: LinearGradient(
                    colors: [
                      darkNavy.withValues(alpha: 0.86),
                      blue.withValues(alpha: 0.45),
                      Colors.transparent,
                    ],
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.28),
                          ),
                        ),
                        child: const Text(
                          "STUDENT DASHBOARD",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        "Welcome Back,\nMohannad",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 29,
                          height: 1.12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              "Student Information",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: darkNavy,
              ),
            ),

            const SizedBox(height: 14),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.86),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.95),
                ),
                boxShadow: [
                  BoxShadow(
                    color: darkNavy.withValues(alpha: 0.08),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  buildStudentRow(
                    Icons.person_rounded,
                    "Student Name",
                    "Mohannad Raed",
                    blue,
                  ),
                  const SizedBox(height: 14),
                  buildStudentRow(
                    Icons.badge_rounded,
                    "Student ID",
                    "202312345",
                    purple,
                  ),
                  const SizedBox(height: 14),
                  buildStudentRow(
                    Icons.calendar_month_rounded,
                    "Academic Year",
                    "Third Year",
                    teal,
                  ),
                  const SizedBox(height: 14),
                  buildStudentRow(
                    Icons.account_balance_rounded,
                    "College",
                    "College of Information Technology",
                    orange,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                buildSmallStat("GPA", "3.74", Icons.auto_graph_rounded),
                buildDivider(),
                buildSmallStat("Courses", "6", Icons.menu_book_rounded),
                buildDivider(),
                buildSmallStat("Hours", "92", Icons.access_time_rounded),
              ],
            ),

            const SizedBox(height: 28),

            const Text(
              "Categories",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: darkNavy,
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: buildCategoryCard(
                    icon: Icons.school_rounded,
                    title: "Academic",
                    subtitle: "Grades, GPA, courses",
                    color: purple,
                    value: "View",
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildCategoryCard(
                    icon: Icons.person_rounded,
                    title: "Personal",
                    subtitle: "Profile and student info",
                    color: teal,
                    value: "Profile",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: buildCategoryCard(
                    icon: Icons.app_registration_rounded,
                    title: "Registration",
                    subtitle: "Courses and schedule",
                    color: orange,
                    value: "Open",
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildCategoryCard(
                    icon: Icons.payments_rounded,
                    title: "Finance",
                    subtitle: "Fees and payments",
                    color: red,
                    value: "Check",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget buildStudentRow(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Row(
      children: [
        Container(
          height: 46,
          width: 46,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.13),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(
            icon,
            color: color,
            size: 26,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: darkNavy.withValues(alpha: 0.55),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                style: const TextStyle(
                  color: darkNavy,
                  fontSize: 15.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static Widget buildSmallStat(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.80),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: darkNavy.withValues(alpha: 0.06),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: blue,
              size: 28,
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                color: darkNavy,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              style: TextStyle(
                color: darkNavy.withValues(alpha: 0.55),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget buildDivider() {
    return const SizedBox(width: 10);
  }

  static Widget buildCategoryCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required String value,
  }) {
    return Container(
      height: 178,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: color.withValues(alpha: 0.22),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 54,
            width: 54,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(
              icon,
              color: color,
              size: 31,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(
              color: darkNavy,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: TextStyle(
              color: darkNavy.withValues(alpha: 0.58),
              fontSize: 12.5,
              height: 1.3,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}