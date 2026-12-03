import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../screens/auth/login_screen.dart';
import '../screens/home/admin_home_screen.dart';
import '../screens/home/participant_home_screen.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../widgets/state_widgets.dart';

/// Wrapper untuk memantau status login dan mengarahkan pengguna sesuai role.
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final firestoreService = FirestoreService();

    return StreamBuilder<User?>(
      stream: authService.authStateChanges,
      builder: (context, authSnapshot) {
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: LoadingStateWidget(message: 'Memeriksa sesi login...'),
          );
        }

        final user = authSnapshot.data;
        if (user == null) {
          return const LoginScreen();
        }

        return FutureBuilder<UserModel?>(
          future: firestoreService.getUserProfile(user.uid),
          builder: (context, profileSnapshot) {
            if (profileSnapshot.connectionState == ConnectionState.waiting) {
              return const Scaffold(
                body: LoadingStateWidget(message: 'Memuat profil pengguna...'),
              );
            }

            if (profileSnapshot.hasError) {
              return Scaffold(
                body: ErrorStateWidget(
                  message: 'Gagal memuat profil: ${profileSnapshot.error}',
                  onRetry: () => authService.logout(),
                ),
              );
            }

            final userProfile = profileSnapshot.data;
            if (userProfile == null) {
              return Scaffold(
                body: ErrorStateWidget(
                  message: 'Data profil tidak ditemukan di database.',
                  onRetry: () => authService.logout(),
                ),
              );
            }

            if (userProfile.role == 'admin') {
              return const AdminHomeScreen();
            }
            return const ParticipantHomeScreen();
          },
        );
      },
    );
  }
}
