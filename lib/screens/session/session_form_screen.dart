import 'package:flutter/material.dart';
import '../../models/attendance_session_model.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../../utils/date_helper.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

/// Form tambah atau edit sesi presensi oleh Admin.
class SessionFormScreen extends StatefulWidget {
  final AttendanceSessionModel? session;

  const SessionFormScreen({super.key, this.session});

  @override
  State<SessionFormScreen> createState() => _SessionFormScreenState();
}

class _SessionFormScreenState extends State<SessionFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firestoreService = FirestoreService();
  final _authService = AuthService();

  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  late final TextEditingController _locationController;

  late DateTime _startAt;
  late DateTime _endAt;
  String _status = 'published';
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final s = widget.session;
    _titleController = TextEditingController(text: s?.title ?? '');
    _descController = TextEditingController(text: s?.description ?? '');
    _locationController = TextEditingController(text: s?.location ?? '');
    _status = s?.status ?? 'published';

    final now = DateTime.now();
    _startAt = s?.startAt ?? DateTime(now.year, now.month, now.day, 8, 0);
    _endAt = s?.endAt ?? DateTime(now.year, now.month, now.day, 12, 0);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime({required bool isStart}) async {
    final initial = isStart ? _startAt : _endAt;
    final date = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
    );
    if (time == null) return;

    final picked = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    setState(() {
      if (isStart) {
        _startAt = picked;
      } else {
        _endAt = picked;
      }
    });
  }

  Future<void> _saveSession() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_endAt.isAfter(_startAt)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Waktu selesai harus setelah waktu mulai.'),
        ),
      );
      return;
    }

    setState(() => _isSaving = true);
    try {
      // Jadwal check-in & check-out dihitung otomatis relatif terhadap startAt/endAt
      // agar form tetap sederhana bagi pemula.
      final session = AttendanceSessionModel(
        id: widget.session?.id ?? '',
        title: _titleController.text.trim(),
        description: _descController.text.trim(),
        location: _locationController.text.trim(),
        startAt: _startAt,
        endAt: _endAt,
        checkInOpensAt: _startAt.subtract(const Duration(minutes: 30)),
        checkInOnTimeUntil: _startAt.add(const Duration(minutes: 15)),
        checkInClosesAt: _startAt.add(const Duration(minutes: 60)),
        checkOutOpensAt: _endAt.subtract(const Duration(minutes: 30)),
        checkOutDueAt: _endAt.add(const Duration(minutes: 15)),
        checkOutClosesAt: _endAt.add(const Duration(minutes: 60)),
        status: _status,
        createdBy: _authService.currentUser?.uid ?? '',
      );

      if (widget.session == null) {
        await _firestoreService.createSession(session);
      } else {
        await _firestoreService.updateSession(session);
      }

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan sesi: $e')),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.session != null;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Sesi' : 'Tambah Sesi'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            CustomTextField(
              controller: _titleController,
              label: 'Nama Sesi',
              prefixIcon: Icons.title,
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Nama sesi wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _descController,
              label: 'Deskripsi',
              maxLines: 3,
              prefixIcon: Icons.description_outlined,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _locationController,
              label: 'Lokasi',
              prefixIcon: Icons.location_on_outlined,
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Lokasi wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.access_time),
              title: const Text('Waktu Mulai'),
              subtitle: Text(DateHelper.formatDateTime(_startAt)),
              trailing: const Icon(Icons.edit_calendar_outlined),
              onTap: () => _pickDateTime(isStart: true),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.access_time_filled),
              title: const Text('Waktu Selesai'),
              subtitle: Text(DateHelper.formatDateTime(_endAt)),
              trailing: const Icon(Icons.edit_calendar_outlined),
              onTap: () => _pickDateTime(isStart: false),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _status,
              decoration: InputDecoration(
                labelText: 'Status Sesi',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: const [
                DropdownMenuItem(value: 'draft', child: Text('Draft')),
                DropdownMenuItem(value: 'published', child: Text('Published')),
                DropdownMenuItem(value: 'cancelled', child: Text('Cancelled')),
                DropdownMenuItem(value: 'completed', child: Text('Completed')),
              ],
              onChanged: (val) {
                if (val != null) setState(() => _status = val);
              },
            ),
            const SizedBox(height: 24),
            CustomButton(
              text: isEdit ? 'Simpan Perubahan' : 'Buat Sesi',
              isLoading: _isSaving,
              onPressed: _saveSession,
            ),
          ],
        ),
      ),
    );
  }
}
