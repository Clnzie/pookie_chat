import 'package:google_sign_in/google_sign_in.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final supabase = Supabase.instance.client;

  //Login dengan email dan password
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    final response = await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
    return response;
  }

  // Register akun baru
  Future<AuthResponse> signUp({required String email, password}) async {
    final response = await supabase.auth.signUp(
      email: email,
      password: password,
    );
    return response;
  }

  //Logout
  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  // Mendapatkan user yang sedang login
  User? get currentUser => supabase.auth.currentUser;

  //Mengecek status login
  bool get isLoggedIn => currentUser != null;
}
