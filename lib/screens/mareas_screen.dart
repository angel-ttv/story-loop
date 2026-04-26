import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MareasScreen extends StatelessWidget {
  const MareasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // DATOS MOCK
    final List<Map<String, dynamic>> mareas = [
      {
        "name": "Terror Cósmico",
        "desc": "Donde las sombras susurran y la tinta sangra.",
        "image": "https://picsum.photos/seed/terror/400/200",
        "members": "12k",
        "channels": [
          "reglas-del-abismo",
          "general",
          "relatos-cortos",
          "La Cripta (Voz)",
        ],
      },
      {
        "name": "Club de Romance",
        "desc": "Historias de amor, desamor y cartas perdidas.",
        "image": "https://picsum.photos/seed/romance/400/200",
        "members": "8k",
        "channels": ["bienvenida", "café-literario", "Lectura Conjunta (Voz)"],
      },
      {
        "name": "Sci-Fi & Cyberpunk",
        "desc": "El futuro es ahora. Neón, metal y distopía.",
        "image": "https://picsum.photos/seed/scifi/400/200",
        "members": "9.5k",
        "channels": ["anuncios", "teorías", "worldbuilding"],
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF181818),
      body: CustomScrollView(
        slivers: [
          // --- 1. ENCABEZADO ELEGANTE ---
          SliverAppBar(
            backgroundColor: const Color(0xFF181818),
            expandedHeight: 100.0,
            floating: true,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              title: Text(
                "Mareas",
                style: GoogleFonts.libreBaskerville(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.search, color: Colors.white70),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(
                  Icons.add_circle_outline,
                  color: Color(0xFFD4AF37),
                ),
                onPressed: () {}, // Crear comunidad
              ),
            ],
          ),

          // --- 2. LISTA DE COMUNIDADES (TARJETAS GRANDES) ---
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final marea = mareas[index];
                return _MareaCard(
                  name: marea['name'],
                  desc: marea['desc'],
                  imageUrl: marea['image'],
                  members: marea['members'],
                  channels: marea['channels'],
                );
              }, childCount: mareas.length),
            ),
          ),
        ],
      ),
    );
  }
}

// --- TARJETA DE COMUNIDAD ---
class _MareaCard extends StatelessWidget {
  final String name;
  final String desc;
  final String imageUrl;
  final String members;
  final List<String> channels;

  const _MareaCard({
    required this.name,
    required this.desc,
    required this.imageUrl,
    required this.members,
    required this.channels,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF252525),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            // NAVEGACIÓN: Entrar a la comunidad (Pantalla completa)
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    _MareaDetailScreen(name: name, channels: channels),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // IMAGEN DE PORTADA
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: SizedBox(
                  height: 120,
                  width: double.infinity,
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(color: Colors.grey[900]);
                    },
                  ),
                ),
              ),

              // INFO
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          name,
                          style: GoogleFonts.libreBaskerville(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        // Badge de miembros
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black38,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.people,
                                size: 12,
                                color: Colors.white54,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                members,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      desc,
                      style: GoogleFonts.merriweatherSans(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- PANTALLA INTERNA: DENTRO DE LA MAREA (CANALES) ---
class _MareaDetailScreen extends StatelessWidget {
  final String name;
  final List<String> channels;

  const _MareaDetailScreen({required this.name, required this.channels});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181818),
      appBar: AppBar(
        backgroundColor: const Color(0xFF252525),
        title: Text(
          name,
          style: GoogleFonts.libreBaskerville(
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.people_outline, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Banner de bienvenida
          Container(
            padding: const EdgeInsets.all(16),
            color: const Color(0xFF252525),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Bienvenido a $name",
                  style: GoogleFonts.merriweatherSans(
                    color: const Color(0xFFD4AF37),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  "Selecciona un canal para comenzar a navegar.",
                  style: TextStyle(color: Colors.white38, fontSize: 12),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Colors.white10),

          // Lista de Canales
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: channels.length,
              itemBuilder: (context, index) {
                final channelName = channels[index];
                final isVoice = channelName.contains("(Voz)");

                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 0,
                  ),
                  leading: Icon(
                    isVoice ? Icons.volume_up : Icons.tag,
                    color: isVoice ? Colors.greenAccent : Colors.white54,
                    size: 20,
                  ),
                  title: Text(
                    channelName,
                    style: GoogleFonts.merriweatherSans(
                      color: isVoice ? Colors.white : Colors.white70,
                      fontWeight: isVoice ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  onTap: () {
                    // Acción al entrar al canal
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
