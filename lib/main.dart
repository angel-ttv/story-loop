import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// --- SERVICIOS ---
import 'services/auth_service.dart';
import 'services/database_service.dart';

// --- PANTALLAS ---
import 'screens/vortice_screen.dart';
import 'screens/mareas_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/editor_screen.dart'; // Asegúrate que aquí la clase se llame EditorScreen
import 'screens/nexos_screen.dart';
import 'screens/ideas_screen.dart'; // Asegúrate que aquí la clase se llame IdeasScreen
import 'screens/metas_screen.dart';
import 'screens/utiles_screen.dart';

import 'screens/notifications_screen.dart';

// --- WIDGETS PRO ---
import 'widgets/manuscript_card.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  runApp(const SenseVoraApp());
}

class SenseVoraApp extends StatelessWidget {
  const SenseVoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sense vora',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF181818),
        primaryColor: const Color(0xFFD4AF37),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD4AF37),
          surface: Color(0xFF252525),
        ),
        textTheme: TextTheme(
          displayLarge: GoogleFonts.libreBaskerville(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: GoogleFonts.libreBaskerville(color: Colors.white70),
          bodyMedium: GoogleFonts.merriweatherSans(color: Colors.white60),
        ),
        useMaterial3: true,
      ),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: AuthService().authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: Color(0xFFD4AF37)),
            ),
          );
        }
        return snapshot.hasData ? const MainLayout() : const LoginScreen();
      },
    );
  }
}

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  bool _isWriterMode = false;
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> currentScreens = _isWriterMode
        ? [
            const EscritorioScreen(),
            const UtilesScreen(),
            const IdeasScreen(),
            const MetasScreen(),
            const ProfileScreen(),
          ]
        : [
            const HorizonteScreen(),
            const NexosScreen(),
            const VorticeScreen(),
            const MareasScreen(),
            const ProfileScreen(),
          ];

    return Scaffold(
      backgroundColor: _isWriterMode
          ? const Color(0xFF1A1510)
          : const Color(0xFF181818),
      body: SafeArea(
        bottom: false,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          child: KeyedSubtree(
            key: ValueKey<int>(_currentIndex + (_isWriterMode ? 100 : 0)),
            child: currentScreens[_currentIndex],
          ),
        ),
      ),
      floatingActionButton: _currentIndex == 4 ? _buildWriterToggle() : null,
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildWriterToggle() {
    return FloatingActionButton.extended(
      onPressed: () => setState(() {
        _isWriterMode = !_isWriterMode;
        _currentIndex = 0;
      }),
      backgroundColor: _isWriterMode
          ? const Color(0xFFD4AF37)
          : const Color(0xFF252525),
      foregroundColor: _isWriterMode ? Colors.black : const Color(0xFFD4AF37),
      icon: Icon(_isWriterMode ? Icons.auto_stories : Icons.edit_note),
      label: Text(
        _isWriterMode ? "Ir a Leer" : "Ir a Escribir",
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: _isWriterMode
            ? const Color(0xFF221E1A)
            : const Color(0xFF121212),
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: const Color(0xFFD4AF37),
        unselectedItemColor: Colors.grey[600],
        type: BottomNavigationBarType.fixed,
        items: _isWriterMode ? _writerItems() : _readerItems(),
      ),
    );
  }

  List<BottomNavigationBarItem> _writerItems() => const [
    BottomNavigationBarItem(icon: Icon(Icons.desk), label: 'Taller'),
    BottomNavigationBarItem(
      icon: Icon(Icons.build_circle_outlined),
      label: 'Útiles',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.light_mode_outlined),
      label: 'Ideas',
    ),
    BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Metas'),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Yo'),
  ];

  List<BottomNavigationBarItem> _readerItems() => const [
    BottomNavigationBarItem(icon: Icon(Icons.auto_stories), label: 'Horizonte'),
    BottomNavigationBarItem(icon: Icon(Icons.mail_outline), label: 'Nexos'),
    BottomNavigationBarItem(icon: Icon(Icons.history_edu), label: 'Vórtice'),
    BottomNavigationBarItem(icon: Icon(Icons.forum_outlined), label: 'Mareas'),
    BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Esencia'),
  ];
}

class HorizonteScreen extends StatelessWidget {
  const HorizonteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Horizonte",
                style: GoogleFonts.libreBaskerville(
                  fontSize: 28,
                  color: Colors.white,
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.notifications_none,
                  color: Colors.white54,
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NotificationsScreen(),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: DatabaseService().getHorizonte(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(color: Color(0xFFD4AF37)),
                );
              }
              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const Center(
                  child: Text(
                    "El horizonte está vacío...",
                    style: TextStyle(color: Colors.white24),
                  ),
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context, index) {
                  final doc = snapshot.data!.docs[index];
                  final data = doc.data() as Map<String, dynamic>;

                  return ManuscriptCard(
                    postId: doc.id,
                    author: data['authorName'] ?? "Anónimo",
                    authorId: data['authorId'] ?? "",
                    isZenith: data['isZenith'] ?? false,
                    content: data['contentHTML'] ?? "",
                    bookTitle: data['title'] ?? "Sin título",
                    coverUrl: data['coverUrl'],
                    likes: data['likes'] ?? 0,
                    ecos: data['ecos'] ?? 0,
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class EscritorioScreen extends StatelessWidget {
  const EscritorioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          "Mi Taller",
          style: GoogleFonts.libreBaskerville(
            fontSize: 28,
            color: const Color(0xFFD4AF37),
          ),
        ),
        const SizedBox(height: 30),
        _buildCreateButton(context),
        const SizedBox(height: 30),
        Text(
          "EN PROGRESO",
          style: GoogleFonts.merriweatherSans(
            fontSize: 12,
            letterSpacing: 1.5,
            color: Colors.white38,
          ),
        ),
        const SizedBox(height: 15),
        const ProjectCard(
          title: "El Último Suspiro del Sol",
          type: "Novela",
          progress: 0.45,
          lastEdited: "Hace 2 horas",
        ),
      ],
    );
  }

  Widget _buildCreateButton(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const EditorScreen()),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFD4AF37)),
          borderRadius: BorderRadius.circular(4),
          color: const Color(0xFFD4AF37).withValues(alpha: 0.05),
        ),
        child: Column(
          children: [
            const Icon(
              Icons.add_circle_outline,
              color: Color(0xFFD4AF37),
              size: 30,
            ),
            const SizedBox(height: 10),
            Text(
              "Iniciar Nueva Obra",
              style: GoogleFonts.libreBaskerville(
                color: const Color(0xFFD4AF37),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  final String title;
  final String type;
  final double progress;
  final String lastEdited;

  const ProjectCard({
    super.key,
    required this.title,
    required this.type,
    required this.progress,
    required this.lastEdited,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF222222),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            type.toUpperCase(),
            style: const TextStyle(fontSize: 9, color: Color(0xFFD4AF37)),
          ),
          const SizedBox(height: 5),
          Text(title, style: GoogleFonts.libreBaskerville(fontSize: 16)),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.black,
            color: const Color(0xFFD4AF37),
          ),
        ],
      ),
    );
  }
}
