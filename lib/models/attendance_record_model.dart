import 'package:cloud_firestore/cloud_firestore.dart';

/// Model data presensi peserta pada collection `attendance_records/{sessionId_uid}`.
class AttendanceRecordModel {
  final String id;
  final String sessionId;
  final String sessionTitle;
  final String participantUid;
  final String participantName;
  final DateTime? checkInAt;
  final String checkInStatus; // 'on_time', 'late'
  final String? checkInPhotoPath;
  final DateTime? checkOutAt;
  final String checkOutStatus; // 'not_yet', 'on_time', 'late'
  final String? checkOutPhotoPath;

  AttendanceRecordModel({
    required this.id,
    required this.sessionId,
    required this.sessionTitle,
    required this.participantUid,
    required this.participantName,
    this.checkInAt,
    required this.checkInStatus,
    this.checkInPhotoPath,
    this.checkOutAt,
    required this.checkOutStatus,
    this.checkOutPhotoPath,
  });

  factory AttendanceRecordModel.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return AttendanceRecordModel(
      id: documentId,
      sessionId: map['sessionId'] ?? '',
      sessionTitle: map['sessionTitle'] ?? '',
      participantUid: map['participantUid'] ?? '',
      participantName: map['participantName'] ?? '',
      checkInAt: (map['checkInAt'] as Timestamp?)?.toDate(),
      checkInStatus: map['checkInStatus'] ?? 'on_time',
      checkInPhotoPath: map['checkInPhotoPath'],
      checkOutAt: (map['checkOutAt'] as Timestamp?)?.toDate(),
      checkOutStatus: map['checkOutStatus'] ?? 'not_yet',
      checkOutPhotoPath: map['checkOutPhotoPath'],
    );
  }
}
