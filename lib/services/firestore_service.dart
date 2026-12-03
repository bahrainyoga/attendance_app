import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/attendance_record_model.dart';
import '../models/attendance_session_model.dart';
import '../models/user_model.dart';

/// Service untuk menangani komunikasi dengan Cloud Firestore.
class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ==================== USER PROFILE ====================

  Future<void> createUserProfile({
    required String uid,
    required String displayName,
    required String email,
  }) async {
    await _db.collection('users').doc(uid).set({
      'uid': uid,
      'displayName': displayName,
      'email': email,
      'phone': '',
      'role': 'participant',
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<UserModel?> getUserProfile(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (!doc.exists || doc.data() == null) return null;
    return UserModel.fromMap(doc.data()!, doc.id);
  }

  Future<void> updateUserProfile({
    required String uid,
    required String displayName,
    required String phone,
  }) async {
    await _db.collection('users').doc(uid).update({
      'displayName': displayName.trim(),
      'phone': phone.trim(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // ==================== ATTENDANCE SESSIONS ====================

  Future<void> createSession(AttendanceSessionModel session) async {
    final data = session.toMap();
    data['createdAt'] = FieldValue.serverTimestamp();
    await _db.collection('attendance_sessions').add(data);
  }

  Future<void> updateSession(AttendanceSessionModel session) async {
    await _db
        .collection('attendance_sessions')
        .doc(session.id)
        .update(session.toMap());
  }

  /// Stream semua sesi (untuk Admin).
  Stream<List<AttendanceSessionModel>> streamAllSessions() {
    return _db
        .collection('attendance_sessions')
        .orderBy('startAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => AttendanceSessionModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  /// Stream sesi yang sudah dipublikasikan (untuk Participant).
  Stream<List<AttendanceSessionModel>> streamPublishedSessions() {
    return _db
        .collection('attendance_sessions')
        .where('status', isEqualTo: 'published')
        .orderBy('startAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => AttendanceSessionModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // ==================== ATTENDANCE RECORDS ====================

  String _recordId(String sessionId, String uid) => '${sessionId}_$uid';

  Future<AttendanceRecordModel?> getAttendanceRecord({
    required String sessionId,
    required String uid,
  }) async {
    final doc = await _db
        .collection('attendance_records')
        .doc(_recordId(sessionId, uid))
        .get();
    if (!doc.exists || doc.data() == null) return null;
    return AttendanceRecordModel.fromMap(doc.data()!, doc.id);
  }

  /// Simpan data check-in peserta. Mencegah check-in ganda dengan doc ID `{sessionId}_{uid}`.
  Future<void> checkIn({
    required AttendanceSessionModel session,
    required String uid,
    required String participantName,
    required String photoPath,
  }) async {
    final docRef =
        _db.collection('attendance_records').doc(_recordId(session.id, uid));
    final existing = await docRef.get();
    if (existing.exists) {
      throw Exception('Anda sudah melakukan check-in pada sesi ini.');
    }

    final now = DateTime.now();
    final checkInStatus =
        now.isAfter(session.checkInOnTimeUntil) ? 'late' : 'on_time';

    await docRef.set({
      'sessionId': session.id,
      'sessionTitle': session.title,
      'participantUid': uid,
      'participantName': participantName,
      'checkInAt': FieldValue.serverTimestamp(),
      'checkInStatus': checkInStatus,
      'checkInPhotoPath': photoPath,
      'checkOutAt': null,
      'checkOutStatus': 'not_yet',
      'checkOutPhotoPath': null,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Simpan data check-out peserta.
  Future<void> checkOut({
    required AttendanceSessionModel session,
    required String uid,
    required String photoPath,
  }) async {
    final docRef =
        _db.collection('attendance_records').doc(_recordId(session.id, uid));
    final existing = await docRef.get();
    if (!existing.exists) {
      throw Exception('Anda belum melakukan check-in pada sesi ini.');
    }
    final data = existing.data()!;
    if (data['checkOutAt'] != null) {
      throw Exception('Anda sudah melakukan check-out pada sesi ini.');
    }

    final now = DateTime.now();
    final checkOutStatus =
        now.isAfter(session.checkOutDueAt) ? 'late' : 'on_time';

    await docRef.update({
      'checkOutAt': FieldValue.serverTimestamp(),
      'checkOutStatus': checkOutStatus,
      'checkOutPhotoPath': photoPath,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  /// Stream riwayat presensi pribadi milik Participant.
  Stream<List<AttendanceRecordModel>> streamParticipantHistory(String uid) {
    return _db
        .collection('attendance_records')
        .where('participantUid', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => AttendanceRecordModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  /// Stream seluruh presensi peserta pada sesi tertentu (untuk Admin).
  Stream<List<AttendanceRecordModel>> streamSessionRecords(String sessionId) {
    return _db
        .collection('attendance_records')
        .where('sessionId', isEqualTo: sessionId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => AttendanceRecordModel.fromMap(doc.data(), doc.id))
            .toList());
  }
}
