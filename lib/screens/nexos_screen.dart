import 'chat_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NexosScreen extends StatefulWidget {
  const NexosScreen({super.key});

  @override
  State<NexosScreen> createState() => _NexosScreenState();
}

class _NexosScreenState extends State<NexosScreen> {
  // Filtros limpios
  String _selectedFilter = 'Todos';
  final List<String> _filters = ['Todos', 'No leídos', 'Archivados'];

  // ESTADO DE LA "BÓVEDA OCULTA" (Estilo WhatsApp Plus)
  bool _isSecretMode = false;

  // DATOS MOCK
  final List<ChatModel> _chats = [
    ChatModel(
      name: "Dante_Alighieri_24",
      lastMessage: "¿Has revisado la estrofa?",
      time: "09:30",
      unreadCount: 0,
      isPinned: true,
    ),
    ChatModel(
      name: "Ediciones_Vora",
      lastMessage: "Propuesta de contrato.pdf",
      time: "Ayer",
      unreadCount: 1,
      messageType: MessageType.pdf,
    ),
    ChatModel(
      name: "Ex_Musa",
      lastMessage: "No vuelvas a escribirme sobre eso.",
      time: "Mar",
      unreadCount: 0,
      isArchived: true, // Está en archivados
    ),
    ChatModel(
      name: "Sociedad Secreta",
      lastMessage: "La reunión es a medianoche.",
      time: "00:00",
      unreadCount: 5,
      isHidden:
          true, // <--- ESTE ES UN CHAT OCULTO (Solo visible en modo secreto)
    ),
    ChatModel(
      name: "Crítico_Anónimo",
      lastMessage: "Tu último poema es un plagio.",
      time: "Vie",
      unreadCount: 0,
      isHidden: true, // <--- OTRO OCULTO
    ),
    ChatModel(
      name: "Lector_Errante",
      lastMessage: "Me encantó el final.",
      time: "Lun",
      unreadCount: 0,
      isReadByRecipient: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // LÓGICA DE FILTRADO
    List<ChatModel> filteredChats = _chats.where((chat) {
      if (_isSecretMode) {
        // En modo secreto, SOLO mostramos los ocultos
        return chat.isHidden;
      } else {
        // En modo normal, NUNCA mostramos los ocultos
        if (chat.isHidden) return false;

        // Filtros estándar
        if (_selectedFilter == 'Archivados') return chat.isArchived;
        if (_selectedFilter == 'No leídos')
          return chat.unreadCount > 0 && !chat.isArchived;

        // 'Todos' (Excluye archivados)
        return !chat.isArchived;
      }
    }).toList();

    // Color temático: Dorado normal, Carmesí si estás en modo secreto
    final Color themeColor = _isSecretMode
        ? const Color(0xFFCF6679)
        : const Color(0xFFD4AF37);

    return Scaffold(
      backgroundColor: const Color(0xFF181818),
      body: Column(
        children: [
          // --- HEADER CON TRUCO (Gestos ocultos) ---
          Container(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // EL TRUCO: GestureDetector en el título
                    GestureDetector(
                      onLongPress: () {
                        setState(() {
                          _isSecretMode = !_isSecretMode;
                        });

                        // Feedback visual (Snackbar)
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              _isSecretMode
                                  ? "👁️ Bóveda abierta"
                                  : "🔒 Bóveda cerrada",
                              style: GoogleFonts.merriweatherSans(
                                color: Colors.black,
                              ),
                            ),
                            backgroundColor: themeColor,
                            duration: const Duration(milliseconds: 800),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          Text(
                            _isSecretMode ? "Ocultos" : "Nexos",
                            style: GoogleFonts.libreBaskerville(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: _isSecretMode ? themeColor : Colors.white,
                            ),
                          ),
                          if (_isSecretMode)
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0),
                              child: Icon(
                                Icons.lock_open,
                                color: themeColor,
                                size: 20,
                              ),
                            ),
                        ],
                      ),
                    ),

                    // Iconos de acción
                    Row(
                      children: [
                        if (!_isSecretMode) // Solo mostrar búsqueda en modo normal
                          IconButton(
                            icon: const Icon(
                              Icons.search,
                              color: Colors.white54,
                            ),
                            onPressed: () {},
                          ),
                        IconButton(
                          icon: Icon(Icons.edit_square, color: themeColor),
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          // --- FILTROS (Solo visibles en modo Normal) ---
          if (!_isSecretMode)
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _filters.length,
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  final isSelected = _selectedFilter == filter;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedFilter = filter),
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? themeColor.withOpacity(0.1)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? themeColor : Colors.white12,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          filter,
                          style: GoogleFonts.merriweatherSans(
                            color: isSelected ? themeColor : Colors.white60,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

          // --- LISTA DE CHATS ---
          Expanded(
            child: filteredChats.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _isSecretMode
                              ? Icons.lock_outline
                              : Icons.chat_bubble_outline,
                          size: 50,
                          color: Colors.white10,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _isSecretMode
                              ? "Nada oculto aquí"
                              : "No hay mensajes",
                          style: GoogleFonts.libreBaskerville(
                            color: Colors.white24,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 10),
                    itemCount: filteredChats.length,
                    itemBuilder: (context, index) {
                      return _ChatTile(
                        chat: filteredChats[index],
                        themeColor: themeColor,
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// --- WIDGET: CÉLULA DE CHAT ---
class _ChatTile extends StatelessWidget {
  final ChatModel chat;
  final Color themeColor;

  const _ChatTile({required this.chat, required this.themeColor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatDetailScreen(
              name: chat.name,
              // Asumimos que si tiene el sello en la lista, es Zenith
              // (Puedes pasar chat.isZenith si está disponible en tu modelo ChatModel de nexos,
              // si no, pon 'false' por ahora o actualiza el ChatModel).
              isZenith: false,
            ),
          ),
        );
      },
      splashColor: themeColor.withOpacity(0.1),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            // AVATAR
            CircleAvatar(
              radius: 28,
              backgroundColor: const Color(0xFF252525),
              child: Text(
                chat.name.substring(0, 1),
                style: GoogleFonts.libreBaskerville(
                  color: themeColor,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 15),

            // INFO
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        chat.name,
                        style: GoogleFonts.libreBaskerville(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        chat.time,
                        style: GoogleFonts.merriweatherSans(
                          color: chat.unreadCount > 0
                              ? themeColor
                              : Colors.white24,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      if (chat.messageType == MessageType.pdf)
                        const Padding(
                          padding: EdgeInsets.only(right: 6.0),
                          child: Icon(
                            Icons.picture_as_pdf,
                            size: 14,
                            color: Colors.redAccent,
                          ),
                        ),
                      // Checks
                      if (chat.unreadCount == 0 && !chat.isHidden) ...[
                        Icon(
                          Icons.done_all,
                          size: 16,
                          color: chat.isReadByRecipient
                              ? const Color(0xFF69F0AE)
                              : Colors.white24,
                        ),
                        const SizedBox(width: 4),
                      ],
                      Expanded(
                        child: Text(
                          chat.lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.merriweatherSans(
                            color: chat.unreadCount > 0
                                ? Colors.white
                                : Colors.white54,
                            fontSize: 14,
                            fontWeight: chat.unreadCount > 0
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                      if (chat.isPinned && !chat.isHidden)
                        const Icon(
                          Icons.push_pin,
                          color: Colors.white24,
                          size: 14,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- MODELO ACTUALIZADO ---
enum MessageType { text, pdf, image, audio }

class ChatModel {
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isPinned;
  final bool isReadByRecipient;
  final MessageType messageType;
  // NUEVOS CAMPOS
  final bool isArchived; // Se muestra en el filtro "Archivados"
  final bool isHidden; // Se muestra SOLO en el modo secreto

  ChatModel({
    required this.name,
    required this.lastMessage,
    required this.time,
    this.unreadCount = 0,
    this.isPinned = false,
    this.isReadByRecipient = false,
    this.messageType = MessageType.text,
    this.isArchived = false,
    this.isHidden = false,
  });
}
