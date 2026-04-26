import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChatDetailScreen extends StatefulWidget {
  final String name;
  final bool isZenith;

  const ChatDetailScreen({
    super.key,
    required this.name,
    this.isZenith = false,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _textController = TextEditingController();

  // DATOS MOCK DE LA CONVERSACIÓN
  final List<Map<String, dynamic>> _messages = [
    {
      "isMe": false,
      "text":
          "He leído tu último borrador. El segundo párrafo tiene una cadencia increíble.",
      "time": "10:00",
      "type": "text",
    },
    {
      "isMe": true,
      "text": "¿De verdad? Sentía que el ritmo se rompía un poco al final.",
      "time": "10:02",
      "type": "text",
    },
    {
      "isMe": false,
      "text":
          "Para nada. Es una pausa necesaria. Por cierto, te envío las correcciones de la editorial.",
      "time": "10:05",
      "type": "text",
    },
    {
      "isMe": false,
      "text": "Correcciones_Cap3.pdf",
      "time": "10:05",
      "type": "pdf", // <--- TIPO PDF
      "size": "2.4 MB",
    },
    {
      "isMe": true,
      "text": "¡Gracias! Lo revisaré esta noche.",
      "time": "10:06",
      "type": "text",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212), // Fondo muy oscuro
      appBar: AppBar(
        backgroundColor: const Color(0xFF181818),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFF333333),
              child: Text(
                widget.name[0],
                style: GoogleFonts.libreBaskerville(
                  color: const Color(0xFFD4AF37),
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      widget.name,
                      style: GoogleFonts.libreBaskerville(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (widget.isZenith) ...[
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.verified,
                        color: Color(0xFFD4AF37),
                        size: 14,
                      ),
                    ],
                  ],
                ),
                Text(
                  "Escribiendo...", // Estado
                  style: GoogleFonts.merriweatherSans(
                    color: const Color(0xFFD4AF37),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.call, color: Colors.white54),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white54),
            onPressed: () {},
          ),
        ],
      ),

      body: Column(
        children: [
          // --- LISTA DE MENSAJES ---
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final bool isMe = msg['isMe'];
                final String type = msg['type'];

                return Align(
                  alignment: isMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.75,
                    ),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isMe
                          ? const Color(0xFFD4AF37)
                          : const Color(0xFF252525),
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(12),
                        topRight: const Radius.circular(12),
                        bottomLeft: isMe
                            ? const Radius.circular(12)
                            : const Radius.circular(0),
                        bottomRight: isMe
                            ? const Radius.circular(0)
                            : const Radius.circular(12),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // CONTENIDO DEL MENSAJE
                        if (type == 'pdf')
                          _buildPdfBubble(msg['text'], msg['size'], isMe)
                        else
                          Text(
                            msg['text'],
                            style: GoogleFonts.merriweatherSans(
                              color: isMe ? Colors.black87 : Colors.white,
                              fontSize: 15,
                            ),
                          ),

                        const SizedBox(height: 4),
                        // HORA
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              msg['time'],
                              style: TextStyle(
                                fontSize: 10,
                                color: isMe ? Colors.black45 : Colors.white38,
                              ),
                            ),
                            if (isMe) ...[
                              const SizedBox(width: 4),
                              const Icon(
                                Icons.done_all,
                                size: 12,
                                color: Colors.black54,
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // --- INPUT AREA (BARRA DE ESCRITURA) ---
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: const BoxDecoration(
              color: Color(0xFF181818),
              border: Border(top: BorderSide(color: Colors.white12)),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.add, color: Color(0xFFD4AF37)),
                  onPressed: () {}, // Adjuntar archivo
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: const Color(0xFF252525),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                      controller: _textController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Escribe un mensaje...",
                        hintStyle: GoogleFonts.merriweatherSans(
                          color: Colors.white38,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: const Color(0xFFD4AF37),
                  radius: 22,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.black, size: 20),
                    onPressed: () {
                      if (_textController.text.isNotEmpty) {
                        setState(() {
                          _messages.add({
                            "isMe": true,
                            "text": _textController.text,
                            "time":
                                "${DateTime.now().hour}:${DateTime.now().minute}",
                            "type": "text",
                          });
                          _textController.clear();
                        });
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET ESPECIAL PARA PDFS
  Widget _buildPdfBubble(String fileName, String size, bool isMe) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isMe ? Colors.black12 : Colors.white10,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.picture_as_pdf,
            color: Colors.redAccent,
            size: 30,
          ),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fileName,
                style: GoogleFonts.merriweatherSans(
                  color: isMe ? Colors.black87 : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                size,
                style: GoogleFonts.merriweatherSans(
                  color: isMe ? Colors.black45 : Colors.white38,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
