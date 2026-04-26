import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// IMPORTAMOS LA BASE DE DATOS DEL CÓDICE
import '../data/codice_database.dart';

class ReaderScreen extends StatefulWidget {
  final String title;
  final String content;
  final String author; // Nuevo campo
  final String type; // Nuevo campo

  const ReaderScreen({
    super.key,
    this.title = "El Último Suspiro del Sol",
    this.content = "Contenido...",
    this.author = "Aurelio_Stellar",
    this.type = "Relato",
  });

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  bool _showControls = true;
  double _fontSize = 18.0;
  Color _bgColor = const Color(0xFF181818);
  Color _textColor = Colors.white70;

  // Lista para guardar los términos encontrados por la IA
  List<Map<String, String>> _detectedTerms = [];

  // Texto simulado (Nota: Si pasas contenido real en el constructor, usa widget.content)
  final String _dummyText = """
El reloj de la plaza marcó las tres, pero nadie lo escuchó. El silencio en la ciudad de Vora no era la ausencia de ruido, sino una entidad pesada que se arrastraba por los adoquines húmedos.

Aurelio ajustó el cuello de su abrigo. La niebla tenía sabor a metal y ceniza. No debería haber venido, lo sabía. Los antiguos escritos prohibían cruzar el puente después del anochecer, pero la curiosidad es un veneno lento que siempre encuentra la forma de matarte.

—¿Estás seguro de esto? —preguntó una voz a su espalda.

No se giró. Sabía que era su propia sombra jugándole trucos, o quizás era Eris, la musa que lo había abandonado hacía tres inviernos.

Caminó hacia la biblioteca en ruinas. Las puertas, arrancadas de sus goznes, parecían fauces abiertas esperando devorar a los incautos. Encendió su farol. La luz dorada apenas logró penetrar la oscuridad del vestíbulo.

Allí estaba. El manuscrito. No brillaba, no emitía zumbidos. Simplemente existía sobre el atril de piedra, desafiando al tiempo con su mera presencia. Aurelio extendió la mano, y por un momento, juró que el libro respiró.
  
(Continúa...)
""";

  @override
  void initState() {
    super.initState();
    // --- AQUÍ CONECTAMOS EL CÓDICE ---
    // Escaneamos el texto (usamos _dummyText para probar, o widget.content si ya viene lleno)
    _analyzeText();
  }

  void _analyzeText() {
    // Usamos la función estática que creamos en codice_database.dart
    final terms = CodexDatabase.scanText(_dummyText);
    setState(() {
      _detectedTerms = terms;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,

      // --- BOTÓN FLOTANTE DEL CÓDICE (Solo si hay términos) ---
      floatingActionButton: _detectedTerms.isNotEmpty && _showControls
          ? FloatingActionButton.extended(
              onPressed: _showCodexPanel,
              backgroundColor: const Color(0xFFD4AF37), // Dorado Sense Vora
              foregroundColor: Colors.black,
              icon: const Icon(Icons.auto_stories),
              label: Text(
                "Códice (${_detectedTerms.length})",
                style: GoogleFonts.merriweatherSans(
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          : null,

      body: SafeArea(
        child: Stack(
          children: [
            // --- CONTENIDO DEL LIBRO ---
            GestureDetector(
              onTap: () => setState(() => _showControls = !_showControls),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 60,
                ),
                child: Column(
                  children: [
                    Text(
                      widget.title,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.libreBaskerville(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: _textColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Capítulo I",
                      style: GoogleFonts.merriweatherSans(
                        color: _textColor.withOpacity(0.5),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Text(
                      _dummyText * 2, // Texto largo simulado
                      style: GoogleFonts.libreBaskerville(
                        fontSize: _fontSize,
                        height: 1.8,
                        color: _textColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // --- BARRA SUPERIOR (App Bar Flotante) ---
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              top: _showControls ? 0 : -80,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                color: _bgColor.withOpacity(0.95),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: _textColor),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.bookmark_border, color: _textColor),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: Icon(Icons.format_size, color: _textColor),
                          onPressed: _showAppearanceMenu,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // --- BARRA INFERIOR (Progreso) ---
            AnimatedPositioned(
              duration: const Duration(milliseconds: 200),
              bottom: _showControls ? 0 : -80,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                color: _bgColor.withOpacity(0.95),
                child: Row(
                  children: [
                    Text(
                      "Cap. 1",
                      style: TextStyle(color: _textColor, fontSize: 10),
                    ),
                    Expanded(
                      child: Slider(
                        activeColor: const Color(0xFFD4AF37),
                        inactiveColor: _textColor.withOpacity(0.1),
                        value: 0.2,
                        onChanged: (v) {},
                      ),
                    ),
                    Text(
                      "20%",
                      style: TextStyle(color: _textColor, fontSize: 10),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- PANEL DEL CÓDICE (WIKI) ---
  void _showCodexPanel() {
    showModalBottomSheet(
      context: context,
      backgroundColor:
          Colors.transparent, // Transparente para ver bordes redondeados
      builder: (context) {
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFF222222), // Fondo oscuro
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            border: Border.all(color: const Color(0xFFD4AF37).withOpacity(0.3)),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.auto_awesome, color: Color(0xFFD4AF37)),
                  const SizedBox(width: 10),
                  Text(
                    "Códice del Relato",
                    style: GoogleFonts.libreBaskerville(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Text(
                "Contexto detectado automáticamente.",
                style: GoogleFonts.merriweatherSans(
                  color: Colors.white38,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 20),

              // LISTA HORIZONTAL DE TARJETAS
              SizedBox(
                height: 140,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _detectedTerms.length,
                  itemBuilder: (context, index) {
                    final item = _detectedTerms[index];
                    return Container(
                      width: 260,
                      margin: const EdgeInsets.only(right: 15),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1A1A),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Row(
                        children: [
                          // FOTO
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              item['image']!,
                              width: 60,
                              height: 90,
                              fit: BoxFit.cover,
                              errorBuilder: (ctx, err, stack) => Container(
                                width: 60,
                                height: 90,
                                color: Colors.grey[800],
                                child: const Icon(
                                  Icons.broken_image,
                                  color: Colors.white24,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // INFO
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 6,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFFD4AF37,
                                    ).withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    item['type']!.toUpperCase(),
                                    style: const TextStyle(
                                      color: Color(0xFFD4AF37),
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  item['name']!,
                                  style: GoogleFonts.libreBaskerville(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  item['desc']!,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.merriweatherSans(
                                    color: Colors.white54,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  // --- MENÚ DE APARIENCIA (LETRA Y TEMA) ---
  void _showAppearanceMenu() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF222222),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          width: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.min, // Se ajusta al contenido
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Tamaño de letra",
                style: TextStyle(color: Colors.white54),
              ),
              Slider(
                value: _fontSize,
                min: 12,
                max: 30,
                activeColor: const Color(0xFFD4AF37),
                onChanged: (v) => setState(() => _fontSize = v),
              ),
              const SizedBox(height: 20),
              const Text("Tema", style: TextStyle(color: Colors.white54)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _themeOption(
                    const Color(0xFF181818),
                    Colors.white70,
                    "Noche",
                  ),
                  _themeOption(
                    const Color(0xFFF5E0C3),
                    Colors.black87,
                    "Sepia",
                  ),
                  _themeOption(Colors.white, Colors.black, "Día"),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _themeOption(Color bg, Color txt, String label) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _bgColor = bg;
          _textColor = txt;
        });
        Navigator.pop(context);
      },
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: bg,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey),
            ),
            child: Center(
              child: Text(
                "Aa",
                style: TextStyle(color: txt, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(color: Colors.white38, fontSize: 10),
          ),
        ],
      ),
    );
  }
}
