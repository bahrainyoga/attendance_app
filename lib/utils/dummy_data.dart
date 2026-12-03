/// Data dummy sementara untuk Fase 2 (Pembuatan UI).
/// Akan diganti dengan data asli dari Firestore pada Fase 3 & 4.
class DummyData {
  static const String adminName = 'Admin Kampus';
  static const String adminEmail = 'admin@smartattendance.id';

  static const String participantName = 'Ahmad Fauzi';
  static const String participantEmail = 'ahmad@student.id';
  static const String participantPhone = '081234567890';

  static final List<Map<String, dynamic>> sessions = [
    {
      'id': 'session_001',
      'title': 'Workshop Flutter Dasar',
      'description':
          'Kegiatan pembelajaran dasar Flutter dan pengenalan widget untuk pemula.',
      'location': 'Laboratorium Komputer 1',
      'date': '1 Des 2026',
      'startTime': '08:00',
      'endTime': '12:00',
      'checkInWindow': '07:30 - 08:30',
      'checkOutWindow': '11:30 - 12:30',
      'status': 'published', // draft, published, cancelled, completed
      'participantCount': 24,
    },
    {
      'id': 'session_002',
      'title': 'Seminar Keamanan Aplikasi Mobile',
      'description':
          'Membahas praktik terbaik keamanan autentikasi dan database pada aplikasi mobile.',
      'location': 'Aula Utama Gedung B',
      'date': '2 Des 2026',
      'startTime': '09:00',
      'endTime': '11:30',
      'checkInWindow': '08:30 - 09:15',
      'checkOutWindow': '11:15 - 12:00',
      'status': 'published',
      'participantCount': 45,
    },
    {
      'id': 'session_003',
      'title': 'Rapat Evaluasi Mingguan',
      'description': 'Evaluasi progres proyek pembelajaran mahasiswa.',
      'location': 'Ruang Rapat 2',
      'date': '3 Des 2026',
      'startTime': '13:00',
      'endTime': '15:00',
      'checkInWindow': '12:30 - 13:15',
      'checkOutWindow': '14:45 - 15:30',
      'status': 'draft',
      'participantCount': 0,
    },
  ];

  static final List<Map<String, dynamic>> attendanceRecords = [
    {
      'id': 'rec_001',
      'sessionId': 'session_001',
      'sessionTitle': 'Workshop Flutter Dasar',
      'participantName': 'Ahmad Fauzi',
      'date': '1 Des 2026',
      'checkInAt': '07:50',
      'checkInStatus': 'on_time', // on_time, late
      'checkOutAt': '12:05',
      'checkOutStatus': 'on_time', // not_yet, on_time, late
    },
    {
      'id': 'rec_002',
      'sessionId': 'session_002',
      'sessionTitle': 'Seminar Keamanan Aplikasi Mobile',
      'participantName': 'Budi Santoso',
      'date': '2 Des 2026',
      'checkInAt': '09:10',
      'checkInStatus': 'late',
      'checkOutAt': null,
      'checkOutStatus': 'not_yet',
    },
    {
      'id': 'rec_003',
      'sessionId': 'session_001',
      'sessionTitle': 'Workshop Flutter Dasar',
      'participantName': 'Siti Aminah',
      'date': '1 Des 2026',
      'checkInAt': '08:05',
      'checkInStatus': 'late',
      'checkOutAt': '12:00',
      'checkOutStatus': 'on_time',
    },
  ];
}
