import 'package:cloud_firestore/cloud_firestore.dart';

/// Model data sesi presensi pada collection `attendance_sessions/{sessionId}`.
class AttendanceSessionModel {
  final String id;
  final String title;
  final String description;
  final String location;
  final DateTime startAt;
  final DateTime endAt;
  final DateTime checkInOpensAt;
  final DateTime checkInOnTimeUntil;
  final DateTime checkInClosesAt;
  final DateTime checkOutOpensAt;
  final DateTime checkOutDueAt;
  final DateTime checkOutClosesAt;
  final String status; // 'draft', 'published', 'cancelled', 'completed'
  final String createdBy;

  AttendanceSessionModel({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.startAt,
    required this.endAt,
    required this.checkInOpensAt,
    required this.checkInOnTimeUntil,
    required this.checkInClosesAt,
    required this.checkOutOpensAt,
    required this.checkOutDueAt,
    required this.checkOutClosesAt,
    required this.status,
    required this.createdBy,
  });

  factory AttendanceSessionModel.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    DateTime parseTs(dynamic val) {
      if (val is Timestamp) return val.toDate();
      return DateTime.now();
    }

    return AttendanceSessionModel(
      id: documentId,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      location: map['location'] ?? '',
      startAt: parseTs(map['startAt']),
      endAt: parseTs(map['endAt']),
      checkInOpensAt: parseTs(map['checkInOpensAt']),
      checkInOnTimeUntil: parseTs(map['checkInOnTimeUntil']),
      checkInClosesAt: parseTs(map['checkInClosesAt']),
      checkOutOpensAt: parseTs(map['checkOutOpensAt']),
      checkOutDueAt: parseTs(map['checkOutDueAt']),
      checkOutClosesAt: parseTs(map['checkOutClosesAt']),
      status: map['status'] ?? 'draft',
      createdBy: map['createdBy'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'location': location,
      'startAt': Timestamp.fromDate(startAt),
      'endAt': Timestamp.fromDate(endAt),
      'checkInOpensAt': Timestamp.fromDate(checkInOpensAt),
      'checkInOnTimeUntil': Timestamp.fromDate(checkInOnTimeUntil),
      'checkInClosesAt': Timestamp.fromDate(checkInClosesAt),
      'checkOutOpensAt': Timestamp.fromDate(checkOutOpensAt),
      'checkOutDueAt': Timestamp.fromDate(checkOutDueAt),
      'checkOutClosesAt': Timestamp.fromDate(checkOutClosesAt),
      'status': status,
      'createdBy': createdBy,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}
