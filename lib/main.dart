
import 'package:flutter/material.dart';

void main() {
  runApp(const Ador2App());
}

const green = Color(0xFF20C997);
const darkGreen = Color(0xFF008C63);
const pageColor = Color(0xFFF8FAF9);

class Ador2App extends StatelessWidget {
  const Ador2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ador 2',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pageColor,
        fontFamily: 'Roboto',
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
  int selectedTop = 1;
  int selectedCategory = 0;
  int selectedBottom = 0;

  final topTabs = ['Following', 'Party', 'Live'];

  final categories = [
    'All',
    'South Asia',
    'Southeast Asia',
    'Latin America',
    'Europe',
  ];

  final rooms = [
    {
      'title': 'COUNTRY MANAGER',
      'host': 'Ador Official',
      'country': 'Bangladesh',
      'members': '291',
      'color': Color(0xFF302080),
      'emoji': '👑',
    },
    {
      'title': 'BD MR. BLACK ROOM',
      'host': 'BD Mr. Black',
      'country': 'Bangladesh',
      'members': '5280',
      'color': Color(0xFFFF83BB),
      'emoji': '🌹',
    },
    {
      'title': 'BANGLA VOICE ROOM',
      'host': 'Bangla Host',
      'country': 'Bangladesh',
      'members': '125',
      'color': Color(0xFF087A4A),
      'emoji': '🇧🇩',
    },
    {
      'title': 'FRIENDSHIP ROOM',
      'host': 'Voice Star',
      'country': 'India',
      'members': '860',
      'color': Color(0xFF1268D8),
      'emoji': '🎤',
    },
    {
      'title': 'NIGHT VOICE PARTY',
      'host': 'Night Host',
      'country': 'Pakistan',
      'members': '420',
      'color': Color(0xFF6124A8),
      'emoji': '🌙',
    },
    {
      'title': 'MUSIC & FRIENDSHIP',
      'host': 'Music Star',
      'country': 'India',
      'members': '320',
      'color': Color(0xFFE05C9D),
      'emoji': '🎵',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    topHeader(),
                    mainBanner(),
                    promoCards(),
                    roomStrip(),
                    categoryTabs(),
                    roomGrid(),
                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),
            bottomNavigation(),
          ],
        ),
      ),
    );
  }

  Widget topHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 15),
      child: Row(
        children: [
          ...List.generate(topTabs.length, (index) {
            return GestureDetector(
              onTap: () {
                setState(() => selectedTop = index);
              },
              child: Container(
                margin: const EdgeInsets.only(right: 22),
                child: Text(
                  topTabs[index],
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: selectedTop == index
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: selectedTop == index
                        ? Colors.black
                        : Colors.grey,
                  ),
                ),
              ),
            );
          }),
          const Spacer(),
          Container(
            width: 65,
            height: 45,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.search, size: 30),
            ),
          ),
        ],
      ),
    );
  }

  Widget mainBanner() {
    return Container(
      height: 155,
      margin: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF180C52),
            Color(0xFF8B27C9),
            Color(0xFF29145F),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 18,
            top: 22,
            child: Text(
              '✨  CELEBRITY HOST\n       RANKING  ✨',
              style: const TextStyle(
                color: Color(0xFFFFD66B),
                fontSize: 25,
                fontWeight: FontWeight.w900,
                height: 1.5,
              ),
            ),
          ),
          const Positioned(
            right: 22,
            bottom: 15,
            child: Icon(
              Icons.emoji_events,
              size: 75,
              color: Color(0xFFFFD45C),
            ),
          ),
          const Positioned(
            left: 20,
            bottom: 14,
            child: Text(
              '★ LIVE • HOST • RANKING ★',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget promoCards() {
    final colors = [
      [const Color(0xFFFFA52D), const Color(0xFFFFE39A)],
      [const Color(0xFFFF74B8), const Color(0xFFFFD7EC)],
      [const Color(0xFF1677EF), const Color(0xFF8CCAFF)],
    ];

    final icons = [
      Icons.emoji_events,
      Icons.favorite,
      Icons.workspace_premium,
    ];

    return SizedBox(
      height: 112,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 10,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        itemBuilder: (context, index) {
          return Container(
            width: 125,
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: colors[index]),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              icons[index],
              color: Colors.white,
              size: 55,
            ),
          );
        },
      ),
    );
  }

  Widget roomStrip() {
    return SizedBox(
      height: 120,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        scrollDirection: Axis.horizontal,
        children: [
          GestureDetector(
            onTap: () {},
            child: const SizedBox(
              width: 75,
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Color(0xFFB7F1E3),
                    child: Icon(
                      Icons.meeting_room,
                      size: 32,
                      color: darkGreen,
                    ),
                  ),
                  SizedBox(height: 7),
                  Text('My Room'),
                ],
              ),
            ),
          ),
          ...List.generate(7, (index) {
            return Container(
              width: 83,
              margin: const EdgeInsets.only(right: 5),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: [
                      Colors.pink.shade100,
                      Colors.amber.shade100,
                      Colors.blue.shade100,
                      Colors.green.shade100,
                    ][index % 4],
                    child: Text(
                      ['BD', 'SR', 'AD', 'JS'][index % 4],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    ['BD Star', 'SR Host', 'Ador', 'JS Club'][index % 4],
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Text(
                    '❤️ Hot',
                    style: TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget categoryTabs() {
    return SizedBox(
      height: 52,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              setState(() => selectedCategory = index);
            },
            child: Container(
              margin: const EdgeInsets.only(right: 22),
              alignment: Alignment.center,
              child: Text(
                categories[index],
                style: TextStyle(
                  fontSize: 16,
                  color: selectedCategory == index
                      ? darkGreen
                      : Colors.grey,
                  fontWeight: selectedCategory == index
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget roomGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: rooms.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 12,
          childAspectRatio: 0.76,
        ),
        itemBuilder: (context, index) {
          final room = rooms[index];

          return GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${room['title']} - Room coming soon'),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(17),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 7,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: room['color'] as Color,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Stack(
                        children: [
                          Center(
                            child: Text(
                              room['emoji'] as String,
                              style: const TextStyle(fontSize: 65),
                            ),
                          ),
                          Positioned(
                            top: 8,
                            left: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'LIVE',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 7, 8, 3),
                    child: Text(
                      '🇧🇩  ${room['title']}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 3, 8, 8),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.person,
                          size: 17,
                          color: Colors.grey,
                        ),
                        Expanded(
                          child: Text(
                            room['host'] as String,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 11),
                          ),
                        ),
                        const Icon(
                          Icons.bar_chart,
                          size: 16,
                          color: Colors.grey,
                        ),
                        Text(
                          room['members'] as String,
                          style: const TextStyle(fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget bottomNavigation() {
    final icons = [
      Icons.home,
      Icons.sports_esports_outlined,
      Icons.public,
      Icons.chat_bubble_outline,
      Icons.person_outline,
    ];

    final labels = [
      'Home',
      'Game',
      'Discover',
      'Message',
      'Profile',
    ];

    return Container(
      height: 72,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFEAEAEA)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(icons.length, (index) {
          return GestureDetector(
            onTap: () {
              setState(() => selectedBottom = index);
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icons[index],
                  size: 25,
                  color: selectedBottom == index
                      ? green
                      : Colors.grey,
                ),
                const SizedBox(height: 3),
                Text(
                  labels[index],
                  style: TextStyle(
                    fontSize: 10,
                    color: selectedBottom == index
                        ? darkGreen
                        : Colors.grey,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
