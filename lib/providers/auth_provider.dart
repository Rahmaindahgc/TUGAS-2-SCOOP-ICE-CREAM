import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

final authProvider = StateNotifierProvider<AuthNotifier, bool>((ref) { 
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<bool> {
  AuthNotifier() : super(false);

  final FirebaseAuth _auth = FirebaseAuth.instance;

  // ================= EMAIL LOGIN =================
  Future<void> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      state = true;
    } on FirebaseAuthException catch (e) {
      // Ini akan memberitahu Anda secara spesifik kenapa gagal
      if (e.code == 'user-not-found') {
        print('Error: Email tidak terdaftar.');
      } else if (e.code == 'wrong-password') {
        print('Error: Password salah.');
      } else {
        print('Login error: ${e.message}');
      }
      state = false;
      rethrow; // Melempar error agar UI bisa menangkapnya
    }
  }

  // ================= REGISTER =================
  Future<void> register(String name, String email, String password) async {
    try {
      // 1. Buat user baru
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      // 2. Update Display Name di Firebase Auth
      // Kita panggil updateDisplayName agar nama tersimpan di profil user
      await userCredential.user?.updateDisplayName(name);

      // (Opsional) Refresh user untuk memastikan data terbaru tersinkronisasi
      await userCredential.user?.reload();

      state = true;
    } catch (e) {
      print('Register error: $e');
      // Sebaiknya lempar error agar UI bisa menampilkan pesan error ke user
      rethrow;
    }
  }

  // ================= GOOGLE LOGIN =================
  Future<void> loginWithGoogle() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn();

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();

      if (googleUser == null) return;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      await _auth.signInWithCredential(credential);

      state = true;
    } catch (e) {
      print('Google Sign-In error: $e');
    }
  }

  // ================= LOGOUT =================
  Future<void> logout() async {
    await _auth.signOut();
    state = false;
  }
}
