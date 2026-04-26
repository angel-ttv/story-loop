import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RankingScreen extends StatelessWidget {
  const RankingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFF181818),
        appBar: AppBar(
          backgroundColor: const Color(0xFF181818),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            "Cénit",
            style: GoogleFonts.libreBaskerville(color: const Color(0xFFD4AF37)),
          ),
          bottom: TabBar(
            indicatorColor: const Color(0xFFD4AF37),
            labelColor: const Color(0xFFD4AF37),
            unselectedLabelColor: Colors.grey,
            labelStyle: GoogleFonts.merriweatherSans(
              fontWeight: FontWeight.bold,
            ),
            tabs: const [
              Tab(text: "RANKING TOP 100"),
              Tab(text: "ESTADÍSTICAS"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _RankingTab(), // Tabla de posiciones
            _GlobalStatsTab(), // Estadísticas generales
          ],
        ),
      ),
    );
  }
}

// ==========================================
// PESTAÑA 1: EL RANKING (CÉNIT)
// ==========================================
class _RankingTab extends StatelessWidget {
  const _RankingTab();

  @override
  Widget build(BuildContext context) {
    // Datos simulados del TOP
    final top3 = [
      {
        "name": "Dante_24",
        "points": "15,400 XP",
        "img": "https://i.pravatar.cc/150?img=11",
      },
      {
        "name": "Aria_Stellar",
        "points": "18,200 XP",
        "img": "https://i.pravatar.cc/150?img=5",
      }, // TOP 1
      {
        "name": "Pluma_Negra",
        "points": "14,900 XP",
        "img": "https://i.pravatar.cc/150?img=3",
      },
    ];

    return ListView(
      padding: const EdgeInsets.only(top: 20),
      children: [
        // --- EL PODIO (TOP 3) ---
        SizedBox(
          height: 360,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildPodiumUser(top3[0], 2, Colors.grey), // Plata (Izquierda)
              _buildPodiumUser(
                top3[1],
                1,
                const Color(0xFFD4AF37),
              ), // Oro (Centro - Más grande)
              _buildPodiumUser(
                top3[2],
                3,
                const Color(0xFFCD7F32),
              ), // Bronce (Derecha)
            ],
          ),
        ),

        const SizedBox(height: 20),
        const Divider(color: Colors.white10),

        // --- EL RESTO DE LA LISTA (4 al 100) ---
        ListView.builder(
          shrinkWrap:
              true, // Importante para que funcione dentro de otro ListView
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 15, // Simulamos 15 más
          itemBuilder: (context, index) {
            final rank = index + 4;
            return _buildRankTile(rank);
          },
        ),
      ],
    );
  }

  Widget _buildPodiumUser(Map<String, String> user, int rank, Color color) {
    final isFirst = rank == 1;
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Corona para el #1
        if (isFirst)
          const Padding(
            padding: EdgeInsets.only(bottom: 8.0),
            child: Icon(Icons.emoji_events, color: Color(0xFFD4AF37), size: 30),
          ),

        // Avatar con borde de color del rango
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 3),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 15,
                spreadRadius: 1,
              ),
            ],
          ),
          child: CircleAvatar(
            radius: isFirst ? 45 : 35,
            backgroundImage: NetworkImage(user['img']!),
          ),
        ),
        const SizedBox(height: 10),

        // Nombre
        Text(
          user['name']!,
          style: GoogleFonts.libreBaskerville(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: isFirst ? 16 : 14,
          ),
        ),

        // Puntos
        Text(
          user['points']!,
          style: GoogleFonts.merriweatherSans(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        // Bloque del podio visual
        Container(
          width: isFirst ? 100 : 80,
          height: isFirst ? 100 : 70, // Alturas escalonadas
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color.withOpacity(0.3), Colors.transparent],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            border: Border(top: BorderSide(color: color, width: 1)),
          ),
          child: Center(
            child: Text(
              "$rank",
              style: GoogleFonts.libreBaskerville(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRankTile(int rank) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF252525),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            child: Text(
              "#$rank",
              style: GoogleFonts.merriweatherSans(
                color: Colors.white38,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 10),
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.grey[800],
            child: Text(
              "U$rank",
              style: const TextStyle(fontSize: 10, color: Colors.white),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Usuario_Ejemplo_$rank",
                  style: GoogleFonts.libreBaskerville(color: Colors.white),
                ),
                const Text(
                  "Novela Histórica • Nivel 12",
                  style: TextStyle(color: Colors.white38, fontSize: 10),
                ),
              ],
            ),
          ),
          Text(
            "${10000 - (rank * 100)} XP",
            style: GoogleFonts.merriweatherSans(
              color: const Color(0xFFD4AF37),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// PESTAÑA 2: ESTADÍSTICAS GLOBALES
// ==========================================
class _GlobalStatsTab extends StatelessWidget {
  const _GlobalStatsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _statHeader("PULSO DE LA COMUNIDAD"),
        const SizedBox(height: 15),

        // Tarjeta grande
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF252525), Color(0xFF1A1A1A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3)),
          ),
          child: Column(
            children: [
              const Icon(Icons.history_edu, color: Color(0xFFD4AF37), size: 40),
              const SizedBox(height: 10),
              Text(
                "45,203",
                style: GoogleFonts.libreBaskerville(
                  fontSize: 36,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                "Palabras escritas hoy",
                style: TextStyle(color: Colors.white54),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        Row(
          children: [
            Expanded(child: _miniStat("1.2k", "Poemas", Icons.edit_note)),
            const SizedBox(width: 15),
            Expanded(child: _miniStat("340", "Novelas", Icons.book)),
          ],
        ),

        const SizedBox(height: 20),

        _statHeader("GÉNEROS EN TENDENCIA"),
        const SizedBox(height: 15),
        _trendBar("Terror Cósmico", 0.8),
        _trendBar("Romance", 0.65),
        _trendBar("Ciencia Ficción", 0.5),
        _trendBar("Poesía Libre", 0.3),
      ],
    );
  }

  Widget _statHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.merriweatherSans(
        color: Colors.white38,
        fontSize: 12,
        letterSpacing: 2,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _miniStat(String val, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF252525),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white24),
          const SizedBox(height: 10),
          Text(
            val,
            style: GoogleFonts.libreBaskerville(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: const TextStyle(color: Colors.white38, fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _trendBar(String label, double pct) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(color: Colors.white70)),
              Text(
                "${(pct * 100).toInt()}%",
                style: const TextStyle(color: Color(0xFFD4AF37), fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 5),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: pct,
              backgroundColor: Colors.white10,
              color: const Color(0xFFD4AF37),
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }
}
