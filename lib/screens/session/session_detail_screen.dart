import 'package:flutter/material.dart';
import '../../models/attendance_session_model.dart';
import '../../utils/date_helper.dart';
import '../../widgets/attendance_status_badge.dart';
import '../../widgets/custom_button.dart';
import '../attendance/attendance_screen.dart';
import 'session_form_screen.dart';
import 'session_monitor_screen.dart';

/// Halaman detail informasi sesi presensi.
class SessionDetailScreen extends StatelessWidget {
  final AttendanceSessionModel session;
  final bool isAdmin;

  const SessionDetailScreen({
    super.key,
    required this.session,
    required this.isAdmin,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final canCheckIn = session.status == 'published' &&
        now.isAfter(session.checkInOpensAt) &&
        now.isBefore(session.checkInClosesAt);
    final canCheckOut = session.status == 'published' &&
        now.isAfter(session.checkOutOpensAt) &&
        now.isBefore(session.checkOutClosesAt);

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Detail Sesi'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: isAdmin
            ? [
                IconButton(
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SessionFormScreen(session: session),
                      ),
                    );
                  },
                ),
              ]
            : null,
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        session.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    AttendanceStatusBadge(status: session.status),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  session.description.isEmpty ? '-' : session.description,
                  style: TextStyle(color: Colors.grey.shade700, height: 1.4),
                ),
                const Divider(height: 28),
                _InfoRow(
                  icon: Icons.location_on_outlined,
                  label: 'Lokasi',
                  value: session.location,
                ),
                const SizedBox(height: 10),
                _InfoRow(
                  icon: Icons.calendar_today_outlined,
                  label: 'Tanggal & Waktu',
                  value:
                      '${DateHelper.formatDate(session.startAt)} (${DateHelper.formatTime(session.startAt)} - ${DateHelper.formatTime(session.endAt)})',
                ),
                const SizedBox(height: 10),
                _InfoRow(
                  icon: Icons.login,
                  label: 'Jadwal Check-in',
                  value:
                      '${DateHelper.formatTime(session.checkInOpensAt)} - ${DateHelper.formatTime(session.checkInClosesAt)}',
                ),
                const SizedBox(height: 10),
                _InfoRow(
                  icon: Icons.logout,
                  label: 'Jadwal Check-out',
                  value:
                      '${DateHelper.formatTime(session.checkOutOpensAt)} - ${DateHelper.formatTime(session.checkOutClosesAt)}',
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          if (isAdmin) ...[
            CustomButton(
              text: 'Pantau Presensi Peserta',
              icon: Icons.people_outline,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SessionMonitorScreen(session: session),
                  ),
                );
              },
            ),
          ] else ...[
            CustomButton(
              text: canCheckIn
                  ? 'Check-in Sekarang'
                  : 'Check-in Belum Dibuka / Ditutup',
              icon: Icons.camera_alt_outlined,
              onPressed: canCheckIn
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AttendanceScreen(
                            session: session,
                            isCheckIn: true,
                          ),
                        ),
                      );
                    }
                  : null,
            ),
            const SizedBox(height: 12),
            CustomButton(
              text: canCheckOut
                  ? 'Check-out Sekarang'
                  : 'Check-out Belum Dibuka / Ditutup',
              isOutlined: true,
              icon: Icons.camera_alt_outlined,
              onPressed: canCheckOut
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AttendanceScreen(
                            session: session,
                            isCheckIn: false,
                          ),
                        ),
                      );
                    }
                  : null,
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
              Text(
                value,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
