import 'package:cloud_firestore/cloud_firestore.dart';

/// Model data pengguna yang disimpan di Cloud Firestore (`users/{uid}`).
class UserModel {
  final String uid;
  final String displayName;
  final String email;
  final String phone;
  final String role; // 'participant' atau 'admin'
  final DateTime? createdAt;
  final DateTime? updatedAt;

  UserModel({
    required this.uid,
    required this.displayName,
    required this.email,
    this.phone = '',
    this.role = 'participant',
    this.createdAt,
    this.updatedAt,
  });

  /// Mengubah dokumen Firestore menjadi objek UserModel.
  factory UserModel.fromMap(Map<String, dynamic> map, String documentId) {
    return UserModel(
      uid: map['uid'] ?? documentId,
      displayName: map['displayName'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      role: map['role'] ?? 'participant',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate(),
    );
  }

  /// Mengubah objek UserModel menjadi Map untuk disimpan ke Firestore.
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'displayName': displayName,
      'email': email,
      'phone': phone,
      'role': role,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}
