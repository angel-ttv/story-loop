import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Estados de los interruptores
  bool _notifMensajes = true;
  bool _notifGrupos = false;
  bool _privacidadNexos = true;
  bool _modoOscuroPuro = false; // <--- Ahora sí la usaremos

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181818),
      appBar: AppBar(
        backgroundColor: const Color(0xFF181818),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Configuración",
          style: GoogleFonts.libreBaskerville(color: Colors.white),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // --- SECCIÓN 1: CUENTA ---
          _sectionTitle("CUENTA & SEGURIDAD"),
          _settingTile(
            icon: Icons.person_outline,
            title: "Editar Perfil",
            subtitle: "Cambiar nombre, foto y biografía",
            onTap: () {},
          ),
          _settingTile(
            icon: Icons.lock_outline,
            title: "Contraseña",
            subtitle: "Cambiar llave de acceso",
            onTap: () {},
          ),
          _settingTile(
            icon: Icons.verified_outlined,
            title: "Verificación Cénit",
            subtitle: "Solicitar insignia de autor",
            textColor: const Color(0xFFD4AF37),
            iconColor: const Color(0xFFD4AF37),
            onTap: () {},
          ),

          const SizedBox(height: 25),

          // --- SECCIÓN 2: APARIENCIA (AQUÍ ESTABA EL FALTANTE) ---
          _sectionTitle("APARIENCIA"),
          SwitchListTile(
            activeColor: const Color(0xFFD4AF37),
            contentPadding: EdgeInsets.zero,
            title: Text(
              "Negro Puro (AMOLED)",
              style: GoogleFonts.merriweatherSans(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            subtitle: Text(
              "Ahorra batería en pantallas OLED",
              style: GoogleFonts.merriweatherSans(
                color: Colors.white38,
                fontSize: 12,
              ),
            ),
            value: _modoOscuroPuro, // <--- ¡AQUÍ LA USAMOS!
            onChanged: (val) => setState(() => _modoOscuroPuro = val),
          ),

          const SizedBox(height: 25),

          // --- SECCIÓN 3: NEXOS & PRIVACIDAD ---
          _sectionTitle("NEXOS & PRIVACIDAD"),
          SwitchListTile(
            activeColor: const Color(0xFFD4AF37),
            contentPadding: EdgeInsets.zero,
            title: Text(
              "Bóveda Privada",
              style: GoogleFonts.merriweatherSans(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            subtitle: Text(
              "Requerir huella para abrir chats ocultos",
              style: GoogleFonts.merriweatherSans(
                color: Colors.white38,
                fontSize: 12,
              ),
            ),
            value: _privacidadNexos,
            onChanged: (val) => setState(() => _privacidadNexos = val),
          ),
          _settingTile(
            icon: Icons.block,
            title: "Usuarios Bloqueados",
            subtitle: "Gestionar la lista negra",
            onTap: () {},
          ),

          const SizedBox(height: 25),

          // --- SECCIÓN 4: NOTIFICACIONES ---
          _sectionTitle("NOTIFICACIONES"),
          SwitchListTile(
            activeColor: const Color(0xFFD4AF37),
            contentPadding: EdgeInsets.zero,
            title: Text(
              "Mensajes Directos",
              style: GoogleFonts.merriweatherSans(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            value: _notifMensajes,
            onChanged: (val) => setState(() => _notifMensajes = val),
          ),
          SwitchListTile(
            activeColor: const Color(0xFFD4AF37),
            contentPadding: EdgeInsets.zero,
            title: Text(
              "Mareas (Grupos)",
              style: GoogleFonts.merriweatherSans(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
            value: _notifGrupos,
            onChanged: (val) => setState(() => _notifGrupos = val),
          ),

          const SizedBox(height: 40),

          // --- SALIR ---
          Center(
            child: TextButton(
              onPressed: () {
                // Lógica de cerrar sesión
              },
              child: Text(
                "Cerrar Sesión",
                style: GoogleFonts.merriweatherSans(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Text(
              "Sense vora v1.0.0",
              style: GoogleFonts.merriweatherSans(
                color: Colors.white10,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        title,
        style: GoogleFonts.merriweatherSans(
          color: const Color(0xFFD4AF37),
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  Widget _settingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color textColor = Colors.white,
    Color iconColor = Colors.white54,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
      title: Text(
        title,
        style: GoogleFonts.merriweatherSans(color: textColor, fontSize: 16),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.merriweatherSans(
          color: Colors.white38,
          fontSize: 12,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: Colors.white12,
        size: 14,
      ),
    );
  }
}
