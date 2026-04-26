import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RelationshipsScreen extends StatelessWidget {
  final int initialIndex; // 0 para Seguidores, 1 para Seguidos

  const RelationshipsScreen({super.key, this.initialIndex = 0});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: initialIndex,
      child: Scaffold(
        backgroundColor: const Color(0xFF181818),
        appBar: AppBar(
          backgroundColor: const Color(0xFF181818),
          elevation: 0,
          title: Text(
            "Mi Comunidad",
            style: GoogleFonts.libreBaskerville(color: Colors.white),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          bottom: TabBar(
            indicatorColor: const Color(0xFFD4AF37),
            labelColor: const Color(0xFFD4AF37),
            unselectedLabelColor: Colors.white38,
            labelStyle: GoogleFonts.merriweatherSans(
              fontWeight: FontWeight.bold,
            ),
            tabs: const [
              Tab(text: "SEGUIDORES (1.5k)"),
              Tab(text: "SIGUIENDO (340)"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _UserList(type: "followers"),
            _UserList(type: "following"),
          ],
        ),
      ),
    );
  }
}

class _UserList extends StatelessWidget {
  final String type;
  const _UserList({required this.type});

  @override
  Widget build(BuildContext context) {
    // Datos simulados
    final List<String> names = [
      "Lector_Nocturno",
      "Musa_Perdida",
      "Crítico_Boreal",
      "Pluma_Dorada",
      "Dante_24",
      "Kafka_Lover",
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: names.length,
      itemBuilder: (context, index) {
        // --- AQUÍ ELIMINÉ LA VARIABLE QUE NO SE USABA ---

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF252525),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white10),
          ),
          child: Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.grey[800],
                backgroundImage: NetworkImage(
                  "https://i.pravatar.cc/150?img=${index + 10}",
                ),
              ),
              const SizedBox(width: 15),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      names[index],
                      style: GoogleFonts.libreBaskerville(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      index % 2 == 0 ? "Trazo 🖋️" : "Prisma 💎",
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),

              // Botón de Acción
              if (type == "followers")
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.white24),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  child: const Text(
                    "Eliminar",
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                )
              else
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD4AF37),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  child: const Text(
                    "Siguiendo",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
