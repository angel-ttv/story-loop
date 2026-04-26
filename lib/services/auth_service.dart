// lib/services/auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Obtener usuario actual
  User? get currentUser => _auth.currentUser;

  // Stream para escuchar cambios en el estado de autenticación
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // --- 1. REGISTRO CON EMAIL Y CONTRASEÑA ---
  Future<User?> registerWithEmail(
    String email,
    String password,
    String username,
  ) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = result.user;

      if (user != null) {
        // Enviar verificación de email para asegurar calidad de usuarios
        await user.sendEmailVerification();
        // Actualizar perfil de Auth
        await user.updateDisplayName(username);
        // Inicializar documento en Firestore
        await _initializeUserData(user, username, isNewUser: true);
      }
      return user;
    } catch (e) {
      print("Error en registro: $e");
      rethrow;
    }
  }

  // --- 2. LOGIN CON EMAIL Y CONTRASEÑA ---
  Future<User?> signInWithEmail(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      print("Error en login: $e");
      rethrow;
    }
  }

  // --- 3. LOGIN CON GOOGLE (OPTIMIZADO AL 100%) ---
  Future<User?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      UserCredential result = await _auth.signInWithCredential(credential);
      User? user = result.user;

      if (user != null) {
        // Al usar Google, actualizamos la info de perfil por si cambió su foto o nombre
        await _initializeUserData(user, user.displayName, isNewUser: false);
      }
      return user;
    } catch (e) {
      print("Error Google Sign In: $e");
      rethrow;
    }
  }

  // --- 4. CERRAR SESIÓN ---
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
    } catch (e) {
      print("Error al cerrar sesión: $e");
    }
  }

  // --- 5. INICIALIZAR/ACTUALIZAR DATA EN FIRESTORE (EL CORAZÓN) ---
  Future<void> _initializeUserData(
    User user,
    String? username, {
    required bool isNewUser,
  }) async {
    final userRef = _firestore.collection('users').doc(user.uid);
    final doc = await userRef.get();

    // Estructura Pro de Sense Vora
    Map<String, dynamic> userData = {
      'uid': user.uid,
      'email': user.email,
      'lastLogin': FieldValue.serverTimestamp(),
      'photoUrl': user.photoURL ?? "https://i.pravatar.cc/300",
    };

    if (!doc.exists) {
      // SOLO SI ES NUEVO (Campos de creación)
      userData.addAll({
        'name': username ?? 'Viajero Anónimo',
        'username':
            username?.toLowerCase().replaceAll(' ', '_') ??
            'user_${user.uid.substring(0, 5)}',
        'bio': "Un alma nueva en Sense Vora.",
        'tinta': 100, // Bono de bienvenida aumentado
        'rango': 'Trazo', // Rango inicial
        'followersCount': 0,
        'followingCount': 0,
        'isWriter': false,
        'createdAt': FieldValue.serverTimestamp(),
        'status': 'active',
        'settings': {'notifications': true, 'theme': 'dark', 'language': 'es'},
      });
      await userRef.set(userData);
    } else {
      // SI YA EXISTE (Solo actualizamos datos críticos como foto o nombre si se desea)
      // Esto mantiene la base de datos sincronizada con Google Auth
      await userRef.update({
        'lastLogin': FieldValue.serverTimestamp(),
        'photoUrl': user.photoURL ?? doc.get('photoUrl'),
      });
    }
  }
}
