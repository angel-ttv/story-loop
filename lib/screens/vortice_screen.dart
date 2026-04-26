import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
// Se eliminó firebase_auth porque no se usaba directamente aquí
import 'ranking_screen.dart';

class VorticeScreen extends StatefulWidget {
  const VorticeScreen({super.key});

  @override
  State<VorticeScreen> createState() => _VorticeScreenState();
}

class _VorticeScreenState extends State<VorticeScreen> {
  final List<String> _categories = [
    'Pulso ⚡',
    'Destellos ✨',
    'Crisol 🧪',
    'Eco 🗣️',
    'Cafelector ☕',
  ];
  int _selectedIndex = 0;
  int _selectedDayIndex = DateTime.now().weekday - 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181818),
      body: SafeArea(
        child: Column(
          children: [
            // --- HEADER ---
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Vórtice",
                    style: GoogleFonts.libreBaskerville(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.emoji_events_outlined,
                          color: Color(0xFFD4AF37),
                        ),
                        tooltip: "Ranking Cénit",
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RankingScreen(),
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.calendar_month_outlined,
                        color: Colors.white54,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            _buildCalendarStrip(),
            const SizedBox(height: 20),
            _buildCategorySelector(),
            const SizedBox(height: 10),

            Expanded(child: _buildBodyForCategory(_selectedIndex)),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarStrip() {
    final days = ["LUN", "MAR", "MIE", "JUE", "VIE", "SAB", "DOM"];
    final now = DateTime.now();
    final monday = now.subtract(Duration(days: now.weekday - 1));

    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 7,
        itemBuilder: (context, index) {
          final dayDate = monday.add(Duration(days: index));
          final isSelected = _selectedDayIndex == index;

          return GestureDetector(
            onTap: () => setState(() => _selectedDayIndex = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 55,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFFD4AF37)
                    : const Color(0xFF252525),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    days[index],
                    style: GoogleFonts.merriweatherSans(
                      color: isSelected ? Colors.black : Colors.white38,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    "${dayDate.day}",
                    style: GoogleFonts.libreBaskerville(
                      color: isSelected ? Colors.black : Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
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

  Widget _buildCategorySelector() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedIndex == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedIndex = index),
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.white.withValues(
                        alpha: 0.1,
                      ) // CORREGIDO: withValues
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? const Color(0xFFD4AF37) : Colors.white12,
                ),
              ),
              child: Text(
                _categories[index],
                style: GoogleFonts.merriweatherSans(
                  color: isSelected ? const Color(0xFFD4AF37) : Colors.white60,
                  fontSize: 12,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBodyForCategory(int index) {
    switch (index) {
      case 0:
        return StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('challenges')
              .where('isActive', isEqualTo: true)
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _sectionTitle("Desafíos en curso"),
                ...snapshot.data!.docs.map((doc) {
                  final data = doc.data() as Map<String, dynamic>;
                  return _buildWarCard(
                    data['user1'],
                    data['user2'],
                    data['topic'],
                    data['p1'],
                    data['p2'],
                  );
                }), // CORREGIDO: Eliminado .toList() innecesario en spread
              ],
            );
          },
        );
      case 2:
      default:
        return StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection('events')
              .orderBy('time')
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: snapshot.data!.docs.length,
              itemBuilder: (context, i) {
                final data =
                    snapshot.data!.docs[i].data() as Map<String, dynamic>;
                return _buildEventCard(
                  data['title'],
                  data['time'],
                  data['place'],
                  Icons.bolt,
                );
              },
            );
          },
        );
    }
  }

  Widget _sectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: GoogleFonts.merriweatherSans(
        fontSize: 12,
        letterSpacing: 1.5,
        color: Colors.white38,
      ),
    );
  }

  Widget _buildWarCard(
    String u1,
    String u2,
    String topic,
    dynamic p1,
    dynamic p2,
  ) {
    double val1 = (p1 is num) ? p1.toDouble() : 1.0;
    double val2 = (p2 is num) ? p2.toDouble() : 1.0;

    return Container(
      margin: const EdgeInsets.only(top: 10, bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                topic,
                style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 12),
              ),
              const Badge(label: Text("LIVE"), backgroundColor: Colors.red),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _warAvatar(u1, Colors.blueAccent),
              Text(
                "VS",
                style: GoogleFonts.libreBaskerville(
                  fontSize: 24,
                  color: Colors.white24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              _warAvatar(u2, Colors.redAccent),
            ],
          ),
          const SizedBox(height: 20),
          LinearProgressIndicator(
            value: val1 / (val1 + val2),
            backgroundColor: Colors.redAccent,
            color: Colors.blueAccent,
            minHeight: 6,
          ),
        ],
      ),
    );
  }

  Widget _warAvatar(String name, Color color) {
    return Column(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: color.withValues(alpha: 0.2), // CORREGIDO
          child: Text(
            name.isNotEmpty ? name[0] : "?",
            style: TextStyle(color: color),
          ),
        ),
        const SizedBox(height: 5),
        Text(name, style: const TextStyle(color: Colors.white, fontSize: 12)),
      ],
    );
  }

  Widget _buildEventCard(
    String title,
    String time,
    String place,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF252525),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFD4AF37)),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.libreBaskerville(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                Text(
                  "$time • $place",
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
