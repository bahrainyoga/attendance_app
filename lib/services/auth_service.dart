import 'package:firebase_auth/firebase_auth.dart';
import 'firestore_service.dart';

/// Service untuk menangani proses autentikasi menggunakan Firebase Authentication.
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirestoreService _firestoreService = FirestoreService();

  /// Stream untuk memantau perubahan status login pengguna secara real-time.
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Mendapatkan pengguna yang sedang login saat ini.
  User? get currentUser => _auth.currentUser;

  /// Mendaftarkan akun baru dengan email & password, lalu menyimpan profil ke Firestore.
  /// Role otomatis ditetapkan sebagai 'participant'.
  Future<User?> register({
    required String displayName,
    required String email,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = credential.user;
    if (user != null) {
      await _firestoreService.createUserProfile(
        uid: user.uid,
        displayName: displayName.trim(),
        email: email.trim(),
      );
    }
    return user;
  }

  /// Login menggunakan email dan password.
  Future<User?> login({
    required String email,
    required String password,
  }) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    return credential.user;
  }

  /// Keluar dari akun (Logout).
  Future<void> logout() async {
    await _auth.signOut();
  }
}
