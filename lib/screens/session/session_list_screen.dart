import 'package:flutter/material.dart';
import '../../models/attendance_session_model.dart';
import '../../services/firestore_service.dart';
import '../../widgets/session_card.dart';
import '../../widgets/state_widgets.dart';
import 'session_detail_screen.dart';
import 'session_form_screen.dart';

/// Halaman daftar sesi presensi dari Firestore.
class SessionListScreen extends StatelessWidget {
  final bool isAdmin;

  const SessionListScreen({super.key, required this.isAdmin});

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();
    final stream = isAdmin
        ? firestoreService.streamAllSessions()
        : firestoreService.streamPublishedSessions();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(isAdmin ? 'Kelola Sesi' : 'Daftar Sesi'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButton: isAdmin
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SessionFormScreen()),
                );
              },
              child: const Icon(Icons.add),
            )
          : null,
      body: StreamBuilder<List<AttendanceSessionModel>>(
        stream: stream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingStateWidget(message: 'Memuat daftar sesi...');
          }
          if (snapshot.hasError) {
            return ErrorStateWidget(message: 'Gagal memuat: ${snapshot.error}');
          }

          final sessions = snapshot.data ?? [];
          if (sessions.isEmpty) {
            return const EmptyStateWidget(
              title: 'Belum Ada Sesi',
              subtitle: 'Sesi presensi akan muncul di sini.',
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: sessions.length,
            itemBuilder: (context, index) {
              final session = sessions[index];
              return SessionCard(
                session: session,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SessionDetailScreen(
                        session: session,
                        isAdmin: isAdmin,
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
