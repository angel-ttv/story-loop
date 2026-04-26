import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/auth_service.dart';
import 'reader_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool useSerif = true;
  final User? currentUser = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    final mainFont = useSerif ? GoogleFonts.libreBaskerville : GoogleFonts.lato;

    if (currentUser == null) {
      return const Center(child: Text("Sesión no iniciada"));
    }

    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser!.uid)
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFD4AF37)),
          );
        }

        if (!snapshot.hasData || !snapshot.data!.exists) {
          return const Center(child: Text("Error cargando perfil"));
        }

        final data = snapshot.data!.data() as Map<String, dynamic>;
        final String name = data['name'] ?? "Usuario";
        final String username = data['username'] ?? "anonimo";
        final String bio = data['bio'] ?? "Sin biografía...";
        final String photoUrl = data['photoUrl'] ?? "https://i.pravatar.cc/300";
        final int tinta = data['tinta'] ?? 0;
        final bool isZenith = tinta > 500;
        final String userType = isZenith ? "Cénit 🏵️" : "Trazo 🖋️";

        return Scaffold(
          backgroundColor: const Color(0xFF0F1115),
          appBar: AppBar(
            backgroundColor: const Color(0xFF0F1115),
            elevation: 0,
            actions: [
              IconButton(
                icon: Icon(
                  useSerif ? Icons.text_fields : Icons.font_download,
                  color: Colors.white70,
                ),
                onPressed: () => setState(() => useSerif = !useSerif),
                tooltip: "Cambiar Tipografía",
              ),
              IconButton(
                icon: const Icon(
                  Icons.settings_outlined,
                  color: Colors.white70,
                ),
                onPressed: () => _showSettingsModal(context),
              ),
              const SizedBox(width: 10),
            ],
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                const SizedBox(height: 10),
                // --- AVATAR CON HALO ---
                Stack(
                  alignment: Alignment.center,
                  children: [
                    if (isZenith)
                      Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFFD4AF37,
                              ).withValues(alpha: 0.4), // CORREGIDO
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                          gradient: const LinearGradient(
                            colors: [Color(0xFFD4AF37), Color(0xFFFEE140)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                      ),
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF0F1115),
                          width: 3,
                        ),
                        image: DecorationImage(
                          image: NetworkImage(photoUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    if (isZenith)
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Color(0xFF0F1115),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.verified,
                            color: Color(0xFFD4AF37),
                            size: 24,
                          ),
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 15),
                Text(
                  name,
                  style: mainFont(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "sv/@$username",
                  style: GoogleFonts.lato(
                    fontSize: 14,
                    color: const Color(0xFFD4AF37),
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 10),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05), // CORREGIDO
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Text(
                    userType,
                    style: GoogleFonts.lato(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildStat("Tinta", tinta.toString()),
                    _buildDivider(),
                    _buildStat(
                      "Seguidores",
                      "${(data['followers'] as List?)?.length ?? 0}",
                    ),
                    _buildDivider(),
                    _buildStat(
                      "Siguiendo",
                      "${(data['following'] as List?)?.length ?? 0}",
                    ),
                  ],
                ),

                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    bio,
                    textAlign: TextAlign.center,
                    style: mainFont(
                      fontSize: 15,
                      color: Colors.white60,
                      height: 1.5,
                    ),
                  ),
                ),

                const SizedBox(height: 30),
                // --- TABS ---
                DefaultTabController(
                  length: 2,
                  child: Column(
                    children: [
                      TabBar(
                        indicatorColor: const Color(0xFFD4AF37),
                        labelColor: const Color(0xFFD4AF37),
                        unselectedLabelColor: Colors.grey,
                        labelStyle: GoogleFonts.libreBaskerville(
                          fontWeight: FontWeight.bold,
                        ),
                        tabs: const [
                          Tab(text: "MIS OBRAS"),
                          Tab(text: "ECOS"),
                        ],
                      ),
                      SizedBox(
                        height: 400,
                        child: TabBarView(
                          children: [
                            _buildUserWorksGrid(currentUser!.uid),
                            const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.record_voice_over_outlined,
                                    color: Colors.white12,
                                    size: 50,
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    "No hay ecos recientes",
                                    style: TextStyle(color: Colors.white24),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStat(String label, String count) {
    return Column(
      children: [
        Text(
          count,
          style: GoogleFonts.lato(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.lato(fontSize: 12, color: Colors.white38),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 30,
      width: 1,
      color: Colors.white12,
      margin: const EdgeInsets.symmetric(horizontal: 20),
    );
  }

  Widget _buildUserWorksGrid(String userId) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('posts')
          .where('authorId', isEqualTo: userId)
          .orderBy('timestamp', descending: true)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData)
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFD4AF37)),
          );
        final docs = snapshot.data!.docs;
        if (docs.isEmpty) {
          return const Center(
            child: Text(
              "Aún no has escrito tu primera obra.",
              style: TextStyle(color: Colors.white24),
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.7,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;
            final String title = data['title'] ?? "Sin Título";
            final String type = data['format'] ?? "Obra";

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReaderScreen(
                      title: title,
                      content: data['contentHTML'] ?? "",
                      author: data['authorName'] ?? "Mí",
                      type: type,
                    ),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05), // CORREGIDO
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      type.contains("Poesía") ? Icons.music_note : Icons.book,
                      color: const Color(0xFFD4AF37),
                      size: 30,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      title,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.libreBaskerville(
                        color: Colors.white70,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showSettingsModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A1A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 4, color: Colors.grey[800]),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.edit, color: Colors.white),
                title: const Text(
                  "Editar Perfil",
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.redAccent),
                title: const Text(
                  "Cerrar Sesión",
                  style: TextStyle(color: Colors.redAccent),
                ),
                onTap: () async {
                  Navigator.pop(context);
                  await AuthService().signOut();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
