import 'dart:convert';
import 'dart:typed_data';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

/// Service untuk mengompres foto dan menyimpannya dalam format Base64
/// ke Firebase Realtime Database (`attendance_photos/...`).
class DatabaseService {
  final FirebaseDatabase _rtdb = FirebaseDatabase.instance;

  /// Mengompres file foto dan mengunggahnya ke Firebase Realtime Database.
  /// Mengembalikan path penyimpanan di RTDB.
  Future<String> uploadAttendancePhoto({
    required String filePath,
    required String sessionId,
    required String uid,
    required String type, // 'checkin' atau 'checkout'
  }) async {
    final compressedBytes = await FlutterImageCompress.compressWithFile(
      filePath,
      minWidth: 480,
      minHeight: 480,
      quality: 45,
    );

    if (compressedBytes == null) {
      throw Exception('Gagal mengompres foto.');
    }

    final base64String = base64Encode(compressedBytes);
    final storagePath = 'attendance_photos/$sessionId/$uid/$type';

    await _rtdb.ref(storagePath).set({
      'imageBase64': base64String,
      'updatedAt': ServerValue.timestamp,
    });

    return storagePath;
  }

  /// Mengambil foto Base64 dari Firebase Realtime Database dan mengubahnya ke bytes.
  Future<Uint8List?> getAttendancePhoto(String storagePath) async {
    final snapshot = await _rtdb.ref('$storagePath/imageBase64').get();
    if (!snapshot.exists || snapshot.value == null) return null;
    return base64Decode(snapshot.value.toString());
  }
}
