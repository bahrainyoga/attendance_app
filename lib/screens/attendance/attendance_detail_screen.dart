import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../../models/attendance_record_model.dart';
import '../../services/database_service.dart';
import '../../utils/date_helper.dart';
import '../../widgets/attendance_status_badge.dart';

/// Halaman detail riwayat presensi (untuk Participant dan Admin).
class AttendanceDetailScreen extends StatelessWidget {
  final AttendanceRecordModel record;

  const AttendanceDetailScreen({super.key, required this.record});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Detail Presensi'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.sessionTitle,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Peserta: ${record.participantName}',
                  style: TextStyle(color: Colors.grey.shade700),
                ),
                Text(
                  'Tanggal: ${DateHelper.formatDate(record.checkInAt)}',
                  style: TextStyle(color: Colors.grey.shade700),
                ),
                const Divider(height: 28),
                _DetailSection(
                  title: 'Check-in',
                  time: DateHelper.formatTime(record.checkInAt),
                  status: record.checkInStatus,
                  photoPath: record.checkInPhotoPath,
                ),
                const SizedBox(height: 20),
                _DetailSection(
                  title: 'Check-out',
                  time: record.checkOutAt != null
                      ? DateHelper.formatTime(record.checkOutAt)
                      : 'Belum checkout',
                  status: record.checkOutStatus,
                  photoPath: record.checkOutPhotoPath,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  final String title;
  final String time;
  final String status;
  final String? photoPath;

  const _DetailSection({
    required this.title,
    required this.time,
    required this.status,
    this.photoPath,
  });

  @override
  Widget build(BuildContext context) {
    final databaseService = DatabaseService();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            AttendanceStatusBadge(status: status),
          ],
        ),
        const SizedBox(height: 6),
        Text('Waktu: $time', style: TextStyle(color: Colors.grey.shade700)),
        const SizedBox(height: 10),
        if (photoPath == null || photoPath!.isEmpty)
          Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Center(
              child: Text(
                'Belum ada foto $title',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
              ),
            ),
          )
        else
          FutureBuilder<Uint8List?>(
            future: databaseService.getAttendancePhoto(photoPath!),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const SizedBox(
                  height: 160,
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              final bytes = snapshot.data;
              if (bytes == null) {
                return Container(
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(child: Text('Foto tidak ditemukan')),
                );
              }
              return ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(
                  bytes,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              );
            },
          ),
      ],
    );
  }
}
