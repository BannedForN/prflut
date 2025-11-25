import 'package:flutter/material.dart';

void main() {
  runApp(const MeditationApp());
}

class MeditationApp extends StatelessWidget {
  const MeditationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Manrope',
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const MeditateScreen(),
    );
  }
}

class MeditateScreen extends StatelessWidget {
  const MeditateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Meditate",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.search, size: 28),
                ],
              ),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildChip("All", isActive: true),
                    _buildChip("Bible In a Year"),
                    _buildChip("Dailies"),
                    _buildChip("Minutes"),
                    _buildChip("November"),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFFCDF56),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        height: 140,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            fit: BoxFit.contain,
                            image: AssetImage('assets/images/image.png'),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      "A Song of Moon",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      "Start with the basics",
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: const [
                        Icon(Icons.favorite_border, size: 18),
                        SizedBox(width: 6),
                        Text("9 Sessions", style: TextStyle(fontWeight: FontWeight.w500)),
                        Spacer(),
                        Text("Start", style: TextStyle(fontWeight: FontWeight.bold)),
                        Icon(Icons.chevron_right),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 30),
              GridView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 25,
                  childAspectRatio: 0.75,
                ),
                itemCount: sessions.length,
                itemBuilder: (context, index) {
                  return SessionCard(data: sessions[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChip(String label, {bool isActive = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF039EA2) : const Color(0xFFE6F8F8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.white : const Color(0xFF039EA2),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class SessionData {
  final String title;
  final String author;
  final String duration;
  final Color color;
  final IconData icon;

  SessionData(this.title, this.author, this.duration, this.color, this.icon);
}

final List<SessionData> sessions = [
  SessionData("The Sleep Hour", "Ashna Mukherjee", "3 Sessions", const Color(0xFFF09E54), Icons.nights_stay),
  SessionData("Easy on the Mission", "Peter Mach", "5 minutes", const Color(0xFFFCDF56), Icons.cloud),
  SessionData("Relax with Me", "Amanda James", "3 Sessions", const Color(0xFF4F91F2), Icons.landscape),
  SessionData("Sun and Energy", "Micheal Hiu", "5 minutes", const Color(0xFF039EA2), Icons.wb_sunny),
];

class SessionCard extends StatelessWidget {
  final SessionData data;

  const SessionCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: data.color,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(data.icon, size: 50, color: Colors.white.withOpacity(0.5)),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          data.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          data.author,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Icon(Icons.favorite_border, size: 14, color: Colors.grey[600]),
            const SizedBox(width: 4),
            Text(data.duration, style: TextStyle(fontSize: 11, color: Colors.grey[600])),
            const Spacer(),
            const Text("Start", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
            const Icon(Icons.chevron_right, size: 16),
          ],
        )
      ],
    );
  }
}
