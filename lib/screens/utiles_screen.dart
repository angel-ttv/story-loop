import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';

class UtilesScreen extends StatefulWidget {
  const UtilesScreen({super.key});

  @override
  State<UtilesScreen> createState() => _UtilesScreenState();
}

class _UtilesScreenState extends State<UtilesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1510), // Fondo Taller
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Caja de Herramientas",
          style: GoogleFonts.libreBaskerville(color: const Color(0xFFD4AF37)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HEADER ---
            Text(
              "RECURSOS TÉCNICOS",
              style: GoogleFonts.merriweatherSans(
                color: Colors.white38,
                fontSize: 12,
                letterSpacing: 1.5,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),

            // --- GRID DE HERRAMIENTAS ---
            Expanded(
              child: GridView.count(
                crossAxisCount: 2, // 2 columnas
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.85, // Un poco más altas que anchas
                children: [
                  _ToolCard(
                    title: "Generador de Nombres",
                    icon: Icons.badge_outlined,
                    description: "Personajes y Lugares",
                    color: const Color(0xFF81C784), // Verde suave
                    onTap: _showNameGenerator, // <--- FUNCIONALIDAD
                  ),
                  _ToolCard(
                    title: "Dados de Historia",
                    icon: Icons.casino_outlined,
                    description: "3 Conceptos al azar",
                    color: const Color(0xFFE57373), // Rojo suave
                    onTap: _showStoryDice, // <--- FUNCIONALIDAD
                  ),
                  _ToolCard(
                    title: "Diccionario",
                    icon: Icons.menu_book_outlined,
                    description: "Sinónimos y Rimas",
                    color: const Color(0xFF64B5F6),
                    onTap: () {}, // Futura integración API
                  ),
                  _ToolCard(
                    title: "Pomodoro",
                    icon: Icons.timer_outlined,
                    description: "Temporizador de flujo",
                    color: const Color(0xFFFFD54F),
                    onTap: () {},
                  ),
                  _ToolCard(
                    title: "Métrica",
                    icon: Icons.format_list_numbered,
                    description: "Contador de sílabas",
                    color: const Color(0xFFBA68C8),
                    onTap: () {},
                  ),
                  _ToolCard(
                    title: "Tarot Literario",
                    icon: Icons.style_outlined,
                    description: "Arquetipos de Jung",
                    color: const Color(0xFFA1887F),
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- LÓGICA: GENERADOR DE NOMBRES ---
  void _showNameGenerator() {
    final prefixes = ["Aer", "Thal", "Mor", "Ily", "Vor", "Zel", "Kae", "Dra"];
    final suffixes = ["on", "ia", "us", "dor", "th", "wyn", "ar", "is"];

    // Generamos un nombre al azar
    final random = Random();
    String name =
        prefixes[random.nextInt(prefixes.length)] +
        suffixes[random.nextInt(suffixes.length)];

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF25221E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(30),
          height: 250,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "TU PERSONAJE SE LLAMA:",
                style: TextStyle(color: Colors.white38),
              ),
              const SizedBox(height: 20),
              Text(
                name,
                style: GoogleFonts.libreBaskerville(
                  fontSize: 36,
                  color: const Color(0xFFD4AF37),
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  _showNameGenerator(); // Generar otro
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white10,
                ),
                icon: const Icon(Icons.refresh, color: Colors.white),
                label: const Text(
                  "Generar otro",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // --- LÓGICA: DADOS DE HISTORIA ---
  void _showStoryDice() {
    final icons = [
      Icons.key,
      Icons.castle,
      Icons.local_florist,
      Icons.dangerous,
      Icons.diamond,
      Icons.flight,
      Icons.pets,
      Icons.science,
      Icons.water_drop,
      Icons.fire_extinguisher,
    ];
    final random = Random();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF25221E),
          title: Text(
            "Inspiración",
            style: GoogleFonts.libreBaskerville(color: Colors.white),
          ),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(3, (index) {
              return Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFD4AF37)),
                ),
                child: Icon(
                  icons[random.nextInt(icons.length)],
                  color: const Color(0xFFD4AF37),
                  size: 30,
                ),
              );
            }),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                "Cerrar",
                style: TextStyle(color: Colors.white54),
              ),
            ),
          ],
        );
      },
    );
  }
}

// --- WIDGET TARJETA DE HERRAMIENTA ---
class _ToolCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String description;
  final Color color;
  final VoidCallback onTap;

  const _ToolCard({
    required this.title,
    required this.icon,
    required this.description,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF25221E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 5,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 30),
                ),
                const SizedBox(height: 15),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.libreBaskerville(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.merriweatherSans(
                    color: Colors.white38,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
