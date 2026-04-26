import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MetasScreen extends StatelessWidget {
  const MetasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1510), // Fondo cálido oscuro (Taller)
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Mis Compromisos",
          style: GoogleFonts.libreBaskerville(color: const Color(0xFFD4AF37)),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history, color: Colors.white54),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. META DIARIA (CIRCULAR) ---
            _buildDailyGoalCard(),

            const SizedBox(height: 30),

            // --- 2. TÍTULO SECCIÓN RETOS ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "DESAFÍOS ACTIVOS",
                  style: GoogleFonts.merriweatherSans(
                    color: Colors.white38,
                    fontSize: 12,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Ver todos",
                  style: GoogleFonts.merriweatherSans(
                    color: const Color(0xFFD4AF37),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // --- 3. LISTA DE RETOS ---
            _ChallengeCard(
              title: "Sprint de Tinta",
              description: "Escribe 500 palabras en menos de 30 minutos.",
              reward: "50 XP",
              progress: 0.7, // 70% completado
              icon: Icons.timer_outlined,
              color: const Color(0xFFE57373), // Rojo suave
            ),
            _ChallengeCard(
              title: "Sin Mirar Atrás",
              description:
                  "Escribe durante 1 hora sin usar la tecla de borrar.",
              reward: "Insignia: Pluma de Acero",
              progress: 0.3,
              icon: Icons.edit_off,
              color: const Color(0xFF81C784), // Verde suave
            ),
            _ChallengeCard(
              title: "El Noctámbulo",
              description: "Publica un verso entre las 00:00 y las 03:00 AM.",
              reward: "20 XP",
              progress: 0.0,
              icon: Icons.nights_stay,
              color: const Color(0xFF64B5F6), // Azul suave
            ),

            const SizedBox(height: 30),

            // --- 4. RACHA SEMANAL ---
            Text(
              "CONSTANCIA",
              style: GoogleFonts.merriweatherSans(
                color: Colors.white38,
                fontSize: 12,
                letterSpacing: 1.5,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            _buildWeeklyStreak(),
          ],
        ),
      ),
    );
  }

  // WIDGET: Meta Diaria Grande
  Widget _buildDailyGoalCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF25221E),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          // Círculo de Progreso
          SizedBox(
            width: 80,
            height: 80,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CircularProgressIndicator(
                  value: 0.65, // 65% completado
                  strokeWidth: 8,
                  backgroundColor: Colors.white10,
                  color: const Color(0xFFD4AF37),
                ),
                Center(
                  child: Text(
                    "65%",
                    style: GoogleFonts.merriweatherSans(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          // Textos
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Objetivo Diario",
                  style: GoogleFonts.merriweatherSans(
                    color: Colors.white54,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "650",
                        style: GoogleFonts.libreBaskerville(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(
                        text: " / 1000 palabras",
                        style: GoogleFonts.merriweatherSans(
                          color: Colors.white38,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD4AF37).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    "🔥 12 días en racha",
                    style: TextStyle(
                      color: Color(0xFFD4AF37),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET: Racha Semanal (Bolitas)
  Widget _buildWeeklyStreak() {
    final days = ["L", "M", "X", "J", "V", "S", "D"];
    final active = [
      true,
      true,
      false,
      true,
      true,
      false,
      false,
    ]; // Simulando datos

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(7, (index) {
        return Column(
          children: [
            Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: active[index] ? const Color(0xFFD4AF37) : Colors.white10,
                border: Border.all(
                  color: active[index]
                      ? const Color(0xFFD4AF37)
                      : Colors.transparent,
                ),
              ),
              child: Center(
                child: active[index]
                    ? const Icon(Icons.check, size: 20, color: Colors.black)
                    : Text(
                        days[index],
                        style: const TextStyle(
                          color: Colors.white38,
                          fontSize: 12,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 8),
            if (index == 4) // Indicador de "Hoy"
              Container(
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        );
      }),
    );
  }
}

// WIDGET: Tarjeta de Reto
class _ChallengeCard extends StatelessWidget {
  final String title;
  final String description;
  final String reward;
  final double progress;
  final IconData icon;
  final Color color;

  const _ChallengeCard({
    required this.title,
    required this.description,
    required this.reward,
    required this.progress,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF25221E),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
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
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: GoogleFonts.merriweatherSans(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.emoji_events,
                          size: 14,
                          color: Color(0xFFFFD700),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          reward,
                          style: const TextStyle(
                            color: Color(0xFFFFD700),
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          // Barra de progreso del reto
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.black,
              color: color,
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }
}
