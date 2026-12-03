import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../models/attendance_session_model.dart';
import '../../services/auth_service.dart';
import '../../services/database_service.dart';
import '../../services/firestore_service.dart';
import '../../services/permission_service.dart';
import '../../widgets/custom_button.dart';

/// Halaman Check-in / Check-out menggunakan kamera, kompresi foto,
/// upload Base64 ke Firebase Realtime Database, dan simpan record ke Firestore.
class AttendanceScreen extends StatefulWidget {
  final AttendanceSessionModel session;
  final bool isCheckIn;

  const AttendanceScreen({
    super.key,
    required this.session,
    required this.isCheckIn,
  });

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  final _picker = ImagePicker();
  final _permissionService = PermissionService();
  final _databaseService = DatabaseService();
  final _firestoreService = FirestoreService();
  final _authService = AuthService();

  File? _photoFile;
  bool _isSubmitting = false;

  Future<void> _takePhoto() async {
    final granted = await _permissionService.requestCameraPermission();
    if (!granted) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Izin kamera diperlukan untuk presensi.')),
      );
      return;
    }

    final picked = await _picker.pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.front,
    );
    if (picked != null && mounted) {
      setState(() => _photoFile = File(picked.path));
    }
  }

  Future<void> _submitAttendance() async {
    if (_photoFile == null) return;
    final user = _authService.currentUser;
    if (user == null) return;

    setState(() => _isSubmitting = true);
    try {
      final type = widget.isCheckIn ? 'checkin' : 'checkout';
      final photoPath = await _databaseService.uploadAttendancePhoto(
        filePath: _photoFile!.path,
        sessionId: widget.session.id,
        uid: user.uid,
        type: type,
      );

      if (widget.isCheckIn) {
        final profile = await _firestoreService.getUserProfile(user.uid);
        await _firestoreService.checkIn(
          session: widget.session,
          uid: user.uid,
          participantName: profile?.displayName ?? user.email ?? 'Peserta',
          photoPath: photoPath,
        );
      } else {
        await _firestoreService.checkOut(
          session: widget.session,
          uid: user.uid,
          photoPath: photoPath,
        );
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${widget.isCheckIn ? "Check-in" : "Check-out"} berhasil!',
          ),
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengirim presensi: $e'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.isCheckIn ? 'Check-in Presensi' : 'Check-out Presensi';

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.session.title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'Ambil foto selfie sebagai bukti ${widget.isCheckIn ? "kehadiran" : "kepulangan"}.',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                clipBehavior: Clip.antiAlias,
                child: _photoFile != null
                    ? Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.file(_photoFile!, fit: BoxFit.cover),
                          Positioned(
                            bottom: 12,
                            right: 12,
                            child: ElevatedButton.icon(
                              onPressed: _isSubmitting ? null : _takePhoto,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Ambil Ulang'),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.camera_alt_outlined,
                            size: 72,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Belum ada foto yang diambil',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 20),
            if (_photoFile == null)
              CustomButton(
                text: 'Ambil Foto Kamera',
                icon: Icons.camera_alt,
                onPressed: _takePhoto,
              )
            else
              CustomButton(
                text: 'Konfirmasi & Kirim',
                icon: Icons.send,
                isLoading: _isSubmitting,
                onPressed: _submitAttendance,
              ),
          ],
        ),
      ),
    );
  }
}
