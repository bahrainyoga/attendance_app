import 'package:flutter/material.dart';

/// Badge warna untuk menampilkan status sesi atau status presensi.
class AttendanceStatusBadge extends StatelessWidget {
  final String status;

  const AttendanceStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final config = _getStatusConfig(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: config.backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        config.label,
        style: TextStyle(
          color: config.textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  _StatusConfig _getStatusConfig(String status) {
    switch (status.toLowerCase()) {
      case 'on_time':
        return _StatusConfig(
          label: 'Tepat Waktu',
          backgroundColor: Colors.green.shade50,
          textColor: Colors.green.shade700,
        );
      case 'late':
        return _StatusConfig(
          label: 'Terlambat',
          backgroundColor: Colors.orange.shade50,
          textColor: Colors.orange.shade800,
        );
      case 'not_yet':
        return _StatusConfig(
          label: 'Belum Checkout',
          backgroundColor: Colors.red.shade50,
          textColor: Colors.red.shade700,
        );
      case 'published':
        return _StatusConfig(
          label: 'Aktif',
          backgroundColor: Colors.blue.shade50,
          textColor: Colors.blue.shade700,
        );
      case 'draft':
        return _StatusConfig(
          label: 'Draft',
          backgroundColor: Colors.grey.shade200,
          textColor: Colors.grey.shade700,
        );
      case 'cancelled':
        return _StatusConfig(
          label: 'Dibatalkan',
          backgroundColor: Colors.red.shade50,
          textColor: Colors.red.shade700,
        );
      case 'completed':
        return _StatusConfig(
          label: 'Selesai',
          backgroundColor: Colors.teal.shade50,
          textColor: Colors.teal.shade700,
        );
      default:
        return _StatusConfig(
          label: status,
          backgroundColor: Colors.grey.shade200,
          textColor: Colors.grey.shade800,
        );
    }
  }
}

class _StatusConfig {
  final String label;
  final Color backgroundColor;
  final Color textColor;

  _StatusConfig({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
  });
}
