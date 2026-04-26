import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181818),
      appBar: AppBar(
        backgroundColor: const Color(0xFF181818),
        title: Text(
          "Actividad",
          style: GoogleFonts.libreBaskerville(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          _buildNotifItem(
            icon: Icons.favorite,
            iconColor: Colors.redAccent,
            text: "**Dante_24** atesoró tu poema 'Invierno'.",
            time: "Hace 5 min",
          ),
          _buildNotifItem(
            icon: Icons.person_add,
            iconColor: const Color(0xFFD4AF37),
            text: "**Musa_Perdida** comenzó a sintonizarte.",
            time: "Hace 1 hora",
            showFollowBack: true,
          ),
          _buildNotifItem(
            icon: Icons.comment,
            iconColor: Colors.blueAccent,
            text:
                "**El_Critico** comentó en 'Reloj de Arena': \"Excelente ritmo.\"",
            time: "Hace 3 horas",
          ),
          _buildNotifItem(
            icon: Icons.auto_awesome,
            iconColor: Colors.purpleAccent,
            text: "¡Felicidades! Has alcanzado el nivel **Pluma de Plata**.",
            time: "Ayer",
            isSystem: true,
          ),
        ],
      ),
    );
  }

  Widget _buildNotifItem({
    required IconData icon,
    required Color iconColor,
    required String text,
    required String time,
    bool showFollowBack = false,
    bool isSystem = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: isSystem
            ? const Color(0xFFD4AF37).withOpacity(0.1)
            : const Color(0xFF252525),
        borderRadius: BorderRadius.circular(8),
        border: isSystem
            ? Border.all(color: const Color(0xFFD4AF37), width: 0.5)
            : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: GoogleFonts.merriweatherSans(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                    children: _parseText(text),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  time,
                  style: const TextStyle(color: Colors.white24, fontSize: 10),
                ),
                if (showFollowBack) ...[
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 30,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD4AF37),
                        foregroundColor: Colors.black,
                      ),
                      child: const Text("Vincular también"),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Pequeña utilidad para poner negritas en el texto simulado
  List<TextSpan> _parseText(String text) {
    List<TextSpan> spans = [];
    final parts = text.split("**");
    for (int i = 0; i < parts.length; i++) {
      if (i % 2 == 1) {
        spans.add(
          TextSpan(
            text: parts[i],
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        );
      } else {
        spans.add(TextSpan(text: parts[i]));
      }
    }
    return spans;
  }
}
