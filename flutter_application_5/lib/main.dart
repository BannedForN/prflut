import 'package:flutter/material.dart';

void main() {
  runApp(const TaskApp());
}

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Manrope',
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF5B67F7),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.description_outlined), label: "Projects"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: "Calendar"),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: "Messages"),
          BottomNavigationBarItem(icon: Icon(Icons.group_outlined), label: "Members"),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 26,
                    backgroundImage: AssetImage('assets/images/avatar.png'),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Good Evening!", style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Text("Dan Smith", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF101438))),
                    ],
                  ),
                  const Spacer(),
                  _buildCircleIcon(Icons.search),
                  const SizedBox(width: 12),
                  _buildCircleIcon(Icons.notifications_outlined, hasDot: true),
                ],
              ),
              const SizedBox(height: 30),
              _buildSectionHeader("My Weekly Tasks", "18 Tasks Pending"),
              const SizedBox(height: 20),
              SizedBox(
                height: 240,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  children: const [
                    WeeklyTaskCard(
                      title: "Create a\nLanding Page",
                      date: "Mon, 12 July 2022",
                      tag1: "UI/UX Design",
                      tag1Color: Color(0xFFEBE9FE),
                      tag1Text: Color(0xFF6F5CE5),
                      tag2: "High",
                      tag2Color: Color(0xFFFDE8E9),
                      tag2Text: Color(0xFFF55E68),
                    ),
                    SizedBox(width: 20),
                    WeeklyTaskCard(
                      title: "Develop a\nWebsite",
                      date: "Mon, 30 July 2022",
                      tag1: "Development",
                      tag1Color: Color(0xFFFFF6E4),
                      tag1Text: Color(0xFFD98F27),
                      tag2: "Low",
                      tag2Color: Color(0xFFE6F9F0),
                      tag2Text: Color(0xFF28C76F),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              _buildSectionHeader("Today's Tasks", "18 Tasks Pending"),
              const SizedBox(height: 20),
              const DailyTaskCard(
                title: "Design 2 App Screens",
                subtitle: "Crypto Wallet App",
                date: "Mon, 10 July 2022",
                isDone: true,
              ),
              const SizedBox(height: 16),
              const DailyTaskCard(
                title: "Design Homepage",
                subtitle: "Water Company Website",
                date: "Mon, 10 July 2022",
                isDone: false,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCircleIcon(IconData icon, {bool hasDot = false}) {
    return Stack(
      children: [
        Container(
          width: 45,
          height: 45,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Icon(icon, color: const Color(0xFF101438)),
        ),
        if (hasDot)
          Positioned(
            right: 12,
            top: 12,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.orange,
                shape: BoxShape.circle,
              ),
            ),
          )
      ],
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF101438))),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          ],
        ),
        const Spacer(),
        const Icon(Icons.tune, color: Colors.black87),
        const SizedBox(width: 16),
        const Icon(Icons.add, size: 28, color: Colors.black87),
      ],
    );
  }
}

class WeeklyTaskCard extends StatelessWidget {
  final String title;
  final String date;
  final String tag1;
  final Color tag1Color;
  final Color tag1Text;
  final String tag2;
  final Color tag2Color;
  final Color tag2Text;

  const WeeklyTaskCard({
    super.key,
    required this.title,
    required this.date,
    required this.tag1,
    required this.tag1Color,
    required this.tag1Text,
    required this.tag2,
    required this.tag2Color,
    required this.tag2Text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 5)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildTag(tag1, tag1Color, tag1Text),
              const SizedBox(width: 8),
              _buildTag(tag2, tag2Color, tag2Text),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, height: 1.2, color: Color(0xFF101438)),
          ),
          const Spacer(),
          const AvatarStack(),
          const SizedBox(height: 20),
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
              const SizedBox(width: 8),
              Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildTag(String text, Color bg, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(text, style: TextStyle(color: textColor, fontSize: 11, fontWeight: FontWeight.bold)),
    );
  }
}

class DailyTaskCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String date;
  final bool isDone;

  const DailyTaskCard({
    super.key,
    required this.title,
    required this.subtitle,
       required this.date,
    required this.isDone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 5)),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF101438),
                        decoration: isDone ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                  ],
                ),
              ),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: isDone ? const Color(0xFF5B67F7) : Colors.transparent,
                  shape: BoxShape.circle,
                  border: isDone ? null : Border.all(color: Colors.grey.shade300),
                ),
                child: isDone ? const Icon(Icons.check, color: Colors.white, size: 20) : null,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(color: Colors.grey.shade100),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
              const SizedBox(width: 8),
              Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              const Spacer(),
              const AvatarStack(radius: 12, fontSize: 10),
            ],
          ),
        ],
      ),
    );
  }
}

class AvatarStack extends StatelessWidget {
  final double radius;
  final double fontSize;

  const AvatarStack({super.key, this.radius = 16, this.fontSize = 12});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: radius * 2,
      width: (radius * 2) * 2.2,
      child: Stack(
        children: [
          _buildAvatar(0, 'assets/images/avatar11.png'),
          _buildAvatar(1, 'assets/images/avatar12.png'),
          Positioned(
            left: (radius * 1.4) * 2,
            child: CircleAvatar(
              radius: radius,
              backgroundColor: const Color(0xFFFFA048),
              child: Text(
                "3+",
                style: TextStyle(color: Colors.white, fontSize: fontSize, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(int index, String url) {
    return Positioned(
      left: (radius * 1.4) * index,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: CircleAvatar(
          radius: radius - 2,
          backgroundImage: AssetImage(url),
        ),
      ),
    );
  }
}
