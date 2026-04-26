import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// Se eliminó el import de cloud_firestore ya que no se usa directamente aquí
import '../services/database_service.dart';
import '../services/storage_service.dart';

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  File? _selectedImage;
  bool _isPublishing = false;
  final String _selectedType = "Novela";

  // --- SELECCIONAR IMAGEN ---
  void _pickImage() async {
    File? image = await StorageService().pickImage();
    if (image != null) {
      setState(() => _selectedImage = image);
    }
  }

  // --- PUBLICAR OBRA ---
  void _publish() async {
    if (_titleController.text.isEmpty || _contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Escribe un título y contenido primero.")),
      );
      return;
    }

    setState(() => _isPublishing = true);

    // Generamos un ID único basado en el tiempo para la imagen
    String tempId = DateTime.now().millisecondsSinceEpoch.toString();
    String? imageUrl;

    try {
      // 1. Subida a Firebase Storage si hay imagen seleccionada
      if (_selectedImage != null) {
        imageUrl = await StorageService().uploadCover(_selectedImage!, tempId);
      }

      // 2. Publicación en Firestore a través del servicio
      await DatabaseService().publishWork(
        title: _titleController.text,
        content: _contentController.text,
        type: _selectedType,
        coverUrl: imageUrl,
      );

      // Verificamos si el widget sigue vivo antes de navegar
      if (!mounted) return;

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error al publicar: $e")));
    } finally {
      if (mounted) {
        setState(() => _isPublishing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1510),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Nueva Obra",
          style: GoogleFonts.libreBaskerville(color: const Color(0xFFD4AF37)),
        ),
        actions: [
          if (_isPublishing)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: CircularProgressIndicator(color: Color(0xFFD4AF37)),
              ),
            )
          else
            TextButton(
              onPressed: _publish,
              child: Text(
                "PUBLICAR",
                style: GoogleFonts.merriweatherSans(
                  color: const Color(0xFFD4AF37),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // --- BOTÓN DE PORTADA ---
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFFD4AF37).withValues(alpha: 0.3),
                  ),
                ),
                child: _selectedImage != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(_selectedImage!, fit: BoxFit.cover),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.add_photo_alternate_outlined,
                            color: Color(0xFFD4AF37),
                            size: 40,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Añadir Portada",
                            style: GoogleFonts.merriweatherSans(
                              color: Colors.white38,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 30),

            // --- CAMPOS DE TEXTO ---
            TextField(
              controller: _titleController,
              textCapitalization: TextCapitalization.sentences,
              style: GoogleFonts.libreBaskerville(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              decoration: const InputDecoration(
                hintText: "Título de la obra...",
                border: InputBorder.none,
                hintStyle: TextStyle(color: Colors.white24),
              ),
            ),
            const Divider(color: Colors.white10),
            TextField(
              controller: _contentController,
              maxLines: null,
              textCapitalization: TextCapitalization.sentences,
              style: GoogleFonts.libreBaskerville(
                fontSize: 18,
                color: Colors.white70,
              ),
              decoration: const InputDecoration(
                hintText: "Escribe aquí tu historia...",
                border: InputBorder.none,
                hintStyle: TextStyle(color: Colors.white24),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
