import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/auth_service.dart'; // <--- Importamos el servicio

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controladores de texto
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _usernameController = TextEditingController(); // Solo para registro

  final AuthService _authService = AuthService(); // Instancia del servicio

  bool isLogin = true; // ¿Está en modo Login o Registro?
  bool isLoading = false;

  // --- LÓGICA DE LOGIN / REGISTRO ---
  void _submit() async {
    setState(() => isLoading = true);

    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();
    String username = _usernameController.text.trim();

    try {
      if (isLogin) {
        // INICIAR SESIÓN
        await _authService.signInWithEmail(email, password);
        // El AuthWrapper en main.dart detectará el cambio y nos llevará al Home
      } else {
        // REGISTRARSE
        if (username.isEmpty) {
          throw "Por favor elige un nombre de pluma (usuario).";
        }
        await _authService.registerWithEmail(email, password, username);

        // --- MENSAJE DE ÉXITO ---
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                "¡Bienvenido! Te enviamos un correo para verificar tu cuenta 📧",
              ),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 4),
            ),
          );
        }
      }
    } catch (e) {
      // Mostrar error bonito
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Error: ${e.toString().replaceAll(RegExp(r'\[.*?\]'), '')}",
          ), // Limpia el código de error
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  // --- LÓGICA GOOGLE ---
  void _googleSubmit() async {
    setState(() => isLoading = true);
    await _authService.signInWithGoogle();
    // No necesitamos navegar manualmente, el AuthWrapper lo hace.
    if (mounted) setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF181818),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // LOGO O ICONO
              const Icon(
                Icons.auto_stories,
                size: 80,
                color: Color(0xFFD4AF37),
              ),
              const SizedBox(height: 20),
              Text(
                "Sense Vora",
                style: GoogleFonts.libreBaskerville(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                isLogin
                    ? "Bienvenido de nuevo, viajero."
                    : "Únete a la historia.",
                style: GoogleFonts.merriweatherSans(color: Colors.white54),
              ),
              const SizedBox(height: 40),

              // CAMPO NOMBRE (Solo si es Registro)
              if (!isLogin) ...[
                _buildTextField(
                  _usernameController,
                  Icons.person,
                  "Nombre de Pluma",
                  false,
                ),
                const SizedBox(height: 15),
              ],

              // CAMPO EMAIL
              _buildTextField(
                _emailController,
                Icons.email_outlined,
                "Correo Electrónico",
                false,
              ),
              const SizedBox(height: 15),

              // CAMPO CONTRASEÑA
              _buildTextField(
                _passwordController,
                Icons.lock_outline,
                "Contraseña",
                true,
              ),
              const SizedBox(height: 30),

              // BOTÓN PRINCIPAL
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: isLoading ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD4AF37),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.black)
                      : Text(
                          isLogin ? "ENTRAR" : "REGISTRARSE",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                ),
              ),

              const SizedBox(height: 20),

              // BOTÓN GOOGLE
              OutlinedButton.icon(
                onPressed: isLoading ? null : _googleSubmit,
                icon: const Icon(
                  Icons.g_mobiledata,
                  size: 30,
                  color: Colors.white,
                ),
                label: const Text(
                  "Continuar con Google",
                  style: TextStyle(color: Colors.white),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white24),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // SWAP LOGIN/REGISTRO
              GestureDetector(
                onTap: () => setState(() => isLogin = !isLogin),
                child: Text(
                  isLogin
                      ? "¿No tienes cuenta? Regístrate"
                      : "¿Ya tienes cuenta? Entra aquí",
                  style: GoogleFonts.merriweatherSans(
                    color: const Color(0xFFD4AF37),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    IconData icon,
    String hint,
    bool isPassword,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF252525),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white38),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white38),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),
        ),
      ),
    );
  }
}
