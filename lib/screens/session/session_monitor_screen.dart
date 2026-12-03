import 'package:flutter/material.dart';
import '../../models/attendance_record_model.dart';
import '../../models/attendance_session_model.dart';
import '../../services/firestore_service.dart';
import '../../widgets/attendance_status_badge.dart';
import '../../widgets/state_widgets.dart';
import '../attendance/attendance_detail_screen.dart';

/// Halaman monitoring daftar presensi peserta pada sesi tertentu (Admin).
class SessionMonitorScreen extends StatelessWidget {
  final AttendanceSessionModel session;

  const SessionMonitorScreen({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    final firestoreService = FirestoreService();

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Monitoring Peserta'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: StreamBuilder<List<AttendanceRecordModel>>(
        stream: firestoreService.streamSessionRecords(session.id),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingStateWidget(message: 'Memuat data peserta...');
          }
          if (snapshot.hasError) {
            return ErrorStateWidget(message: 'Gagal memuat: ${snapshot.error}');
          }

          final records = snapshot.data ?? [];
          if (records.isEmpty) {
            return const EmptyStateWidget(
              title: 'Belum Ada Peserta',
              subtitle: 'Belum ada peserta yang melakukan presensi di sesi ini.',
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: records.length,
            itemBuilder: (context, index) {
              final record = records[index];
              return Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(color: Colors.grey.shade200),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  title: Text(
                    record.participantName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        AttendanceStatusBadge(status: record.checkInStatus),
                        AttendanceStatusBadge(status: record.checkOutStatus),
                      ],
                    ),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AttendanceDetailScreen(record: record),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
