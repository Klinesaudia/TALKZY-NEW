
import 'package:flutter/material.dart';

void main() {
  runApp(const TalkzyApp());
}

const Color bg = Color(0xFF10091D);
const Color purple = Color(0xFF9B4DFF);
const Color card = Color(0xFF211432);

class TalkzyApp extends StatelessWidget {
  const TalkzyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TALKZY',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorSchemeSeed: purple,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> rooms = [
    {'name': 'Friends Hangout', 'host': 'Alex', 'users': 128, 'emoji': '🎤'},
    {'name': 'Music Lovers', 'host': 'Sarah', 'users': 86, 'emoji': '🎵'},
    {'name': 'Global Chat', 'host': 'Daniel', 'users': 64, 'emoji': '🌍'},
    {'name': 'Night Vibes', 'host': 'Michael', 'users': 42, 'emoji': '🌙'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const Text(
                    'TALKZY',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 3,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  _circleButton(Icons.notifications_none),
                  const SizedBox(width: 10),
                  _circleButton(Icons.account_circle_outlined),
                ],
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: selectedIndex,
                children: [
                  _homeContent(),
                  _simplePage('Discover', Icons.explore),
                  _simplePage('Messages', Icons.chat_bubble_outline),
                  _simplePage('My Profile', Icons.person_outline),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: card,
        indicatorColor: purple.withValues(alpha: 0.3),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Messages',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _homeContent() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              colors: [Color(0xFF8F36FF), Color(0xFF4216A0)],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'YOUR VOICE, YOUR WORLD',
                style: TextStyle(
                  fontSize: 12,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Connect. Talk.\nMake New Friends.',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 18),
              ElevatedButton.icon(
                onPressed: () => _showMessage('Audio room feature coming soon!'),
                icon: const Icon(Icons.mic),
                label: const Text('Explore Voice Rooms'),
                style: ElevatedButton.styleFrom(
                  foregroundColor: purple,
                  backgroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'Live Voice Rooms',
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        ...rooms.map((room) => _roomCard(room)),
      ],
    );
  }

  Widget _roomCard(Map<String, dynamic> room) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: purple.withValues(alpha: 0.15)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 27,
            backgroundColor: purple.withValues(alpha: 0.2),
            child: Text(room['emoji'], style: const TextStyle(fontSize: 25)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  room['name'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Host: ${room['host']}',
                  style: const TextStyle(color: Colors.white60),
                ),
              ],
            ),
          ),
          Column(
            children: [
              const Icon(Icons.people_alt_outlined, color: purple),
              Text('${room['users']}'),
            ],
          ),
          const SizedBox(width: 10),
          IconButton(
            onPressed: () => _showMessage('Voice rooms are not connected yet.'),
            icon: const Icon(Icons.arrow_forward_ios, size: 17),
          ),
        ],
      ),
    );
  }

  Widget _simplePage(String title, IconData icon) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 65, color: purple),
          const SizedBox(height: 15),
          Text(title, style: const TextStyle(fontSize: 24)),
        ],
      ),
    );
  }

  Widget _circleButton(IconData icon) {
    return CircleAvatar(
      backgroundColor: card,
      child: Icon(icon, color: Colors.white),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
