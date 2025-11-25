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
      theme: ThemeData(
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),
      home: const PodcastScreen(),
    );
  }
}

class PodcastScreen extends StatelessWidget {
  const PodcastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orangeColor = const Color(0xFFF57C29);
    final darkPurpleTop = const Color(0xFF342C6F);
    final darkPurpleBottom = const Color(0xFF1F1446);
    final yellowCard = const Color(0xFFFBE428);
    final creamBackground = const Color(0xFFFDFBF7);

    return Scaffold(
      backgroundColor: creamBackground,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.bottomCenter,
              children: [
                ClipPath(
                  clipper: BottomCurveClipper(),
                  child: Container(
                    height: 380,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.blueAccent,
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage('assets/images/whale.png'),
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.black26, Colors.transparent],
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 20,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white54,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_back, color: Colors.black),
                  ),
                ),
                Positioned(
                  bottom: -35,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: orangeColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: creamBackground, width: 6),
                    ),
                    child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 45),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Text(
                    "Secrets of Atlantis",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    width: 120,
                    child: FollowButton(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: darkPurpleTop,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const CircleAvatar(
                              radius: 24,
                              backgroundImage: AssetImage('assets/images/host_avatar.png'),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Text(
                                        "Codin",
                                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: Colors.white24,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: const Text("Host", style: TextStyle(color: Colors.white70, fontSize: 10)),
                                      )
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  RichText(
                                    text: const TextSpan(
                                      style: TextStyle(color: Colors.white70, fontSize: 12, height: 1.4),
                                      children: [
                                        TextSpan(text: "The Secrets of Atlantis podcast is designed for all fantasy enthusiasts, everything from debunking underwat..."),
                                        TextSpan(
                                          text: "see more",
                                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.black38,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.star, color: Colors.white, size: 14),
                                  SizedBox(width: 4),
                                  Text("4.8 (10)", style: TextStyle(color: Colors.white, fontSize: 12)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.black38,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text("Fantasy", style: TextStyle(color: Colors.white, fontSize: 12)),
                            ),
                            const Spacer(),
                            const Icon(Icons.notifications_none, color: Colors.white),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    decoration: BoxDecoration(
                      color: darkPurpleBottom,
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 120,
                          height: 35,
                          child: Stack(
                            children: [
                              for (int i = 0; i < 4; i++)
                                Positioned(
                                  left: i * 24.0,
                                  child: CircleAvatar(
                                    radius: 16,
                                    backgroundColor: darkPurpleBottom,
                                    child: CircleAvatar(
                                      radius: 14,
                                      backgroundImage: AssetImage('assets/images/avatar${0 + i}.png'),
                                    ),
                                  ),
                                ),
                              const Positioned(
                                left: 96,
                                child: CircleAvatar(
                                  radius: 16,
                                  backgroundColor: Color(0xFFF57C29),
                                  child: Text("+10", style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold)),
                                ),
                              )
                            ],
                          ),
                        ),
                        const Spacer(),
                        const Icon(Icons.sensors, color: Color(0xFFFF4433), size: 18),
                        const SizedBox(width: 6),
                        const Text("Live", style: TextStyle(color: Color(0xFFFF4433), fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Container(
              height: 100,
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: yellowCard,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 20,
                    left: 20,
                    child: Transform.rotate(
                      angle: -0.2,
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF57C29),
                          shape: BoxShape.circle,
                        ),
                        child: const Center(child: Text("˘ ˘", style: TextStyle(fontSize: 20))),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    left: 50,
                    child: Transform.rotate(
                      angle: 0.2,
                      child: Container(
                        width: 55,
                        height: 55,
                        decoration: BoxDecoration(
                          color: Colors.blueAccent,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Center(child: Icon(Icons.face, color: Colors.white, size: 30)),
                      ),
                    ),
                  ),
                  Positioned.fill(
                    left: 120,
                    right: 20,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "Invite your\nfriends to join",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, height: 1.2),
                        ),
                        Icon(Icons.share, size: 24),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class FollowButton extends StatelessWidget {
  const FollowButton({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Color(0xFFF57C29)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(vertical: 10),
      ),
      child: const Text(
        "Follow",
        style: TextStyle(color: Color(0xFFF57C29), fontWeight: FontWeight.bold),
      ),
    );
  }
}

class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height);
    var firstControlPoint = Offset(size.width / 2, size.height - 80);
    var firstEndPoint = Offset(size.width, size.height);
    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
