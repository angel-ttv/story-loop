import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/database_service.dart';
import 'dart:convert';
import 'dart:typed_data';
class ManuscriptCard extends StatefulWidget {
  final String postId;
  final String author;
  final String authorId;
  final String content;
  final String bookTitle;
  final String? coverUrl;
  final int likes;
  final int ecos;
  final bool isZenith;

  const ManuscriptCard({
    super.key,
    required this.postId,
    required this.author,
    required this.authorId,
    required this.content,
    required this.bookTitle,
    this.coverUrl,
    this.likes = 0,
    this.ecos = 0,
    this.isZenith = false,
  });

  @override
  State<ManuscriptCard> createState() => _ManuscriptCardState();
}

class _ManuscriptCardState extends State<ManuscriptCard> {
  final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: const Color(0xFF252525),
        borderRadius: BorderRadius.circular(16),
        border: widget.isZenith
            ? Border.all(color: const Color(0xFFD4AF37), width: 1)
            : Border.all(
                color: Colors.white.withValues(alpha: 0.05),
              ), // CORREGIDO
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3), // CORREGIDO
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- 1. IMAGEN DE PORTADA ---
          if (widget.coverUrl != null && widget.coverUrl!.isNotEmpty)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: Image.network(
                widget.coverUrl!,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 100,
                  color: Colors.black26,
                  child: const Icon(Icons.broken_image, color: Colors.white10),
                ),
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- 2. INFO DEL AUTOR ---
                Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: const Color(0xFFD4AF37),
                      child: Text(
                        widget.author[0].toUpperCase(),
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        widget.author,
                        style: GoogleFonts.merriweatherSans(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    if (widget.isZenith)
                      const Icon(
                        Icons.verified,
                        color: Color(0xFFD4AF37),
                        size: 18,
                      ),
                  ],
                ),

                const SizedBox(height: 16),

                // --- 3. TÍTULO Y TEXTO ---
                Text(
                  widget.bookTitle,
                  style: GoogleFonts.libreBaskerville(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.content,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.libreBaskerville(
                    color: Colors.white70,
                    height: 1.6,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 20),
                Divider(
                  color: Colors.white.withValues(alpha: 0.05), // CORREGIDO
                  thickness: 1,
                ),

                // --- 4. BOTONES DE INTERACCIÓN ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildInteractionButton(
                      icon: _isLiked ? Icons.favorite : Icons.favorite_border,
                      label: widget.likes.toString(),
                      color: _isLiked ? Colors.red : Colors.white38,
                      onTap: () {
                        setState(() => _isLiked = !_isLiked);
                        DatabaseService().toggleLike(widget.postId);
                      },
                    ),

                    _buildInteractionButton(
                      icon: Icons.repeat,
                      label: widget.ecos.toString(),
                      color: Colors.greenAccent.withValues(
                        alpha: 0.7,
                      ), // CORREGIDO
                      onTap: () => _showEcoDialog(context),
                    ),

                    _buildInteractionButton(
                      icon: Icons.chat_bubble_outline,
                      label: "Comentar",
                      color: Colors.white38,
                      onTap: () {
                        // Navegar a comentarios
                      },
                    ),

                    IconButton(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.share_outlined,
                        size: 20,
                        color: Colors.white38,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInteractionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(color: Colors.white38, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }

  void _showEcoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF252525),
        title: Text(
          "¿Crear un Eco?",
          style: GoogleFonts.libreBaskerville(color: Colors.white),
        ),
        content: const Text(
          "Esta obra se compartirá en tu perfil para que tus seguidores la descubran.",
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              "Cancelar",
              style: TextStyle(color: Colors.white38),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD4AF37),
            ),
            onPressed: () {
              DatabaseService().repostWork(widget.postId);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Has creado un Eco de esta obra 🔄"),
                ),
              );
            },
            child: const Text(
              "Repostear",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
