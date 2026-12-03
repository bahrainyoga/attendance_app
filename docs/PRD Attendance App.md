# PRODUCT REQUIREMENTS DOCUMENT (PRD)

# SMART ATTENDANCE – Aplikasi Presensi Berbasis Flutter dan Firebase

**Versi Dokumen:** 1.0\
**Jenis Project:** Project Pembelajaran Flutter dan Firebase\
**Platform:** Android (Flutter)\
**Backend:** Firebase\
**Database:** Cloud Firestore\
**Authentication:** Firebase Authentication\
**Penyimpanan Foto:** Firebase Database

---

## 1. Deskripsi Project

### 1.1 Latar Belakang

Smart Attendance merupakan aplikasi presensi digital yang dikembangkan sebagai project pembelajaran Flutter dengan integrasi Firebase.

Aplikasi ini memungkinkan pengguna melakukan presensi kehadiran melalui fitur check-in dan check-out dengan melampirkan foto sebagai bukti kehadiran.

Aplikasi memiliki dua jenis pengguna, yaitu Admin dan Participant (Peserta). Admin bertugas mengelola sesi atau acara presensi, sedangkan peserta dapat mengikuti sesi yang tersedia, melakukan presensi, dan melihat riwayat kehadirannya.

Project ini dikembangkan secara bertahap untuk mempelajari penerapan Flutter, Firebase Authentication, Cloud Firestore, Firebase Database, pengelolaan state, kamera, serta pengembangan aplikasi menggunakan bantuan AI melalui metode AI-assisted development atau AI vibe coding.

### 1.2 Tujuan Project

1. Memahami penerapan Firebase Authentication untuk registrasi dan login.
2. Memahami pengelolaan profil dan sesi login pengguna.
3. Memahami penyimpanan dan pengambilan data menggunakan Cloud Firestore.
4. Memahami proses mengambil, mengompres, dan mengunggah foto ke Firebase Database.
5. Mengimplementasikan fitur check-in dan check-out berdasarkan jadwal.
6. Memahami implementasi hak akses berdasarkan role pengguna.
7. Mengembangkan aplikasi Flutter secara bertahap dengan bantuan AI.

### 1.3 Gambaran Umum Aplikasi

Aplikasi memiliki fitur utama:

- Registrasi dan login menggunakan email dan password.
- Pengelolaan profil pengguna.
- Dashboard berbeda berdasarkan role.
- Pengelolaan event atau sesi presensi oleh admin.
- Check-in dan check-out menggunakan kamera.
- Penyimpanan foto presensi.
- Riwayat presensi peserta.
- Monitoring seluruh presensi peserta oleh admin.

---

## 2. Role dan Hak Akses Pengguna

Aplikasi memiliki dua role utama.

### 2.1 Admin

Admin bertanggung jawab mengelola seluruh kegiatan presensi.

Hak akses:

1. Login ke aplikasi.
2. Melihat dashboard admin.
3. Membuat sesi atau event presensi.
4. Mengubah informasi sesi presensi.
5. Mengatur jadwal check-in dan check-out.
6. Mengaktifkan, membatalkan, atau menyelesaikan sesi.
7. Melihat daftar peserta yang mengikuti setiap sesi.
8. Melihat seluruh data presensi peserta.
9. Melihat foto check-in dan check-out peserta.
10. Melihat status kehadiran, keterlambatan, dan peserta yang belum checkout.
11. Melihat dan mengubah profil pribadi.

### 2.2 Participant (Peserta)

Peserta merupakan pengguna yang mengikuti kegiatan presensi.

Hak akses:

1. Melakukan registrasi akun.
2. Login dan logout.
3. Melihat dashboard peserta.
4. Melihat daftar sesi presensi yang tersedia.
5. Melihat detail informasi sesi.
6. Melakukan check-in menggunakan kamera.
7. Melakukan check-out menggunakan kamera.
8. Melihat status keterlambatan.
9. Melihat riwayat presensi pribadi.
10. Melihat foto yang dilampirkan pada riwayat presensi.
11. Melihat dan mengubah profil pribadi.

**Ketentuan keamanan role:**

- Pengguna yang melakukan registrasi otomatis mendapatkan role `participant`.
- Pengguna tidak dapat memilih role `admin` saat registrasi.
- Penetapan admin dilakukan secara manual melalui proses tepercaya, misalnya Firebase Console atau mekanisme administrasi khusus.
- Pengguna tidak boleh mengubah role miliknya sendiri.
- Peserta hanya dapat membaca dan mengubah data yang menjadi haknya.

---

## 3. Kebutuhan Fungsional

### 3.1 Authentication

Sistem harus menyediakan fitur autentikasi menggunakan Firebase Authentication.

**Registrasi:**

- Pengguna mengisi nama lengkap, email, dan password.
- Sistem memvalidasi data registrasi.
- Sistem membuat akun menggunakan Firebase Authentication.
- Sistem membuat dokumen profil pengguna di Firestore.
- Role pengguna secara otomatis ditetapkan sebagai `participant`.

**Login:**

- Pengguna memasukkan email dan password.
- Sistem melakukan autentikasi menggunakan Firebase Authentication.
- Sistem mengambil informasi profil dan role dari Firestore.
- Sistem mengarahkan pengguna ke dashboard sesuai role.

**Logout:**

- Pengguna dapat keluar dari akun.
- Sistem menghapus sesi autentikasi aktif melalui Firebase Authentication.
- Pengguna diarahkan kembali ke halaman login.

**Persistensi sesi:**

- Sistem mempertahankan status login menggunakan mekanisme persistensi Firebase Authentication.
- Ketika aplikasi dibuka kembali, sistem memeriksa status autentikasi.
- Pengguna yang masih login langsung diarahkan ke dashboard sesuai role.

### 3.2 User Profile

Setiap pengguna memiliki profil pribadi.

Data profil terdiri dari:

- Nama lengkap.
- Email.
- Nomor telepon (opsional).
- Role.
- Tanggal pembuatan akun.

Fitur:

- Menampilkan informasi profil.
- Mengubah nama lengkap.
- Mengubah nomor telepon.
- Menampilkan email dan role.
- Logout.

Email dan role tidak dapat diubah melalui fitur edit profil biasa.

### 3.3 Session Management

Admin dapat membuat dan mengelola sesi presensi.

Informasi setiap sesi:

| Field             | Keterangan                                   |
| ----------------- | -------------------------------------------- |
| Nama Sesi         | Nama acara atau kegiatan                     |
| Deskripsi         | Penjelasan kegiatan                          |
| Lokasi            | Lokasi pelaksanaan kegiatan                  |
| Waktu Mulai       | Jadwal dimulainya kegiatan                   |
| Waktu Selesai     | Jadwal berakhirnya kegiatan                  |
| Check-in Dibuka   | Waktu peserta mulai boleh check-in           |
| Batas Tepat Waktu | Batas check-in agar tidak dianggap terlambat |
| Check-in Ditutup  | Batas akhir check-in                         |
| Check-out Dibuka  | Waktu peserta mulai boleh checkout           |
| Batas Check-out   | Waktu checkout yang ditargetkan              |
| Check-out Ditutup | Batas akhir checkout                         |
| Status            | Draft, Published, Cancelled, atau Completed  |

Ketentuan:

- Admin dapat membuat sesi baru.
- Admin dapat mengubah informasi sesi.
- Admin dapat memublikasikan sesi agar terlihat oleh peserta.
- Admin dapat membatalkan sesi.
- Sesi berstatus draft tidak dapat dilihat peserta.
- Peserta hanya dapat mengikuti sesi yang sudah dipublikasikan dan tidak dibatalkan.
- Perubahan jadwal harus divalidasi agar urutan waktunya masuk akal.

### 3.4 Check-in

Peserta dapat melakukan check-in pada sesi yang tersedia.

Alur check-in:

1. Peserta membuka halaman detail sesi.
2. Sistem memeriksa status sesi dan waktu check-in.
3. Peserta menekan tombol Check-in.
4. Aplikasi membuka kamera.
5. Peserta mengambil foto.
6. Aplikasi menampilkan preview foto.
7. Peserta mengonfirmasi foto.
8. Aplikasi mengompres foto sebelum diunggah.
9. Foto diunggah ke Firebase Database.
10. Informasi presensi disimpan di Firestore.
11. Sistem menampilkan hasil check-in.

Ketentuan waktu check-in:

- Sebelum waktu check-in dibuka: peserta belum boleh check-in.
- Sampai batas tepat waktu: presensi berstatus `on_time`.
- Setelah batas tepat waktu tetapi sebelum check-in ditutup: presensi berstatus `late`.
- Setelah check-in ditutup: peserta tidak dapat melakukan check-in.
- Peserta tidak dapat melakukan check-in dua kali pada sesi yang sama.

Contoh:

Jadwal kegiatan dimulai pukul 08.00.

- Check-in dibuka: 07.00.
- Batas tepat waktu: 08.00.
- Check-in ditutup: 09.00.

Peserta yang check-in pukul 07.30 berstatus tepat waktu. Peserta yang check-in pukul 08.15 berstatus terlambat. Peserta yang mencoba check-in pukul 09.15 tidak dapat melakukan presensi.

### 3.5 Check-out

Setelah melakukan check-in, peserta dapat melakukan check-out.

Alur check-out:

1. Peserta membuka sesi yang sedang diikuti.
2. Sistem memeriksa apakah peserta sudah melakukan check-in.
3. Sistem memeriksa apakah waktu check-out sudah dibuka.
4. Peserta menekan tombol Check-out.
5. Aplikasi membuka kamera.
6. Peserta mengambil dan mengonfirmasi foto.
7. Foto dikompres.
8. Foto diunggah ke Firebase Database.
9. Data check-out disimpan di Firestore.
10. Sistem menampilkan informasi bahwa check-out berhasil.

Ketentuan:

- Peserta harus melakukan check-in sebelum checkout.
- Peserta tidak dapat melakukan checkout dua kali.
- Checkout hanya dapat dilakukan pada rentang waktu yang ditentukan.
- Apabila melewati batas waktu checkout tetapi checkout belum dilakukan, sistem menampilkan peringatan.
- Peserta yang masih berada dalam rentang checkout yang diizinkan tetap dapat melakukan checkout, tetapi dapat ditandai terlambat checkout.
- Apabila batas akhir checkout terlewati, sistem menampilkan status belum checkout dan informasi tersebut dapat dilihat admin.

### 3.6 Attendance History

Sistem menyediakan halaman riwayat presensi.

**Untuk Participant:**

- Melihat seluruh riwayat presensi pribadi.
- Melihat nama sesi.
- Melihat waktu check-in.
- Melihat waktu check-out.
- Melihat status tepat waktu atau terlambat.
- Melihat status belum checkout.
- Melihat foto check-in dan check-out.

**Untuk Admin:**

- Melihat daftar seluruh sesi.
- Memilih sesi tertentu.
- Melihat daftar seluruh peserta yang melakukan presensi.
- Melihat waktu check-in dan check-out.
- Melihat status keterlambatan.
- Melihat peserta yang belum melakukan checkout.
- Melihat lampiran foto peserta.

---

## 4. User Flow

### 4.1 User Flow Admin

1. Admin membuka aplikasi.
2. Admin login menggunakan email dan password.
3. Sistem memeriksa role pengguna.
4. Sistem mengarahkan admin ke Dashboard Admin.
5. Admin membuka menu Kelola Sesi.
6. Admin membuat sesi presensi baru.
7. Admin mengisi informasi acara dan jadwal check-in/check-out.
8. Admin menyimpan sesi sebagai draft atau memublikasikannya.
9. Sesi yang dipublikasikan muncul di dashboard peserta.
10. Admin membuka sesi untuk memonitor presensi.
11. Admin melihat daftar peserta, status kehadiran, dan foto presensi.

### 4.2 User Flow Participant

1. Peserta membuka aplikasi.
2. Peserta melakukan registrasi jika belum memiliki akun.
3. Peserta login.
4. Sistem mengarahkan peserta ke Dashboard Participant.
5. Peserta melihat daftar sesi yang tersedia.
6. Peserta memilih salah satu sesi.
7. Peserta membaca informasi dan jadwal sesi.
8. Peserta melakukan check-in menggunakan kamera.
9. Peserta mendapatkan informasi keberhasilan check-in atau keterlambatan.
10. Setelah waktu checkout dibuka, peserta melakukan check-out menggunakan kamera.
11. Peserta mendapatkan informasi keberhasilan checkout.
12. Peserta dapat melihat seluruh riwayat presensi melalui halaman History.

---

## 5. Kebutuhan Tampilan UI/UX

### 5.1 Konsep Desain

Desain aplikasi harus memiliki karakteristik:

- Modern, minimalis, dan profesional.
- Warna utama biru dan putih.
- Tampilan bersih dan mudah dipahami.
- Navigasi sederhana.
- Menggunakan reusable widgets.
- Layout responsif.
- Komponen memiliki jarak dan ukuran yang konsisten.
- Informasi status presensi mudah dibedakan secara visual.

### 5.2 Daftar Halaman

**A. Authentication**

- Splash Screen.
- Login Screen.
- Register Screen.

**B. Participant**

- Dashboard Participant.
- Daftar Sesi.
- Detail Sesi.
- Check-in / Check-out.
- Preview Foto.
- History.
- Detail Riwayat Presensi.
- Profile.

**C. Admin**

- Dashboard Admin.
- Daftar Sesi.
- Form Tambah Sesi.
- Form Edit Sesi.
- Detail Sesi.
- Monitoring Peserta.
- Detail Presensi Peserta.
- Profile.

### 5.3 Komponen UI

Gunakan reusable widgets untuk komponen yang digunakan berulang, seperti:

- Custom Button.
- Custom Text Field.
- Session Card.
- Attendance Status Badge.
- Profile Header.
- Loading Indicator.
- Empty State.
- Error State.
- Confirmation Dialog.
- Reusable App Bar.

### 5.4 State Tampilan

Setiap halaman yang mengambil data harus memiliki kondisi:

1. Loading: ketika data sedang dimuat.
2. Success: ketika data berhasil ditampilkan.
3. Empty: ketika belum ada data.
4. Error: ketika terjadi kesalahan.
5. Disabled: ketika fitur belum dapat digunakan, misalnya check-in belum dibuka atau sudah ditutup.

### 5.5 Data Dummy

Pada tahap awal pengembangan UI, gunakan data dummy terlebih dahulu.

Tujuannya:

- Menyelesaikan desain sebelum integrasi backend.
- Memudahkan evaluasi tampilan.
- Memastikan navigasi setiap halaman berjalan.
- Menghindari perubahan UI yang terlalu banyak saat Firebase sudah terintegrasi.

Data dummy tidak boleh digunakan sebagai pengganti data asli setelah integrasi Firebase selesai.

---

## 6. Rancangan Database Firebase

Cloud Firestore digunakan sebagai database utama aplikasi.

### 6.1 Collection Users

Path:

`users/{uid}`

Digunakan untuk menyimpan profil setiap pengguna.

Contoh data:

```json
{
  "uid": "user_001",
  "displayName": "Ahmad",
  "email": "ahmad@email.com",
  "phone": "08123456789",
  "role": "participant",
  "createdAt": "serverTimestamp",
  "updatedAt": "serverTimestamp"
}
```

Ketentuan:

- Dokumen menggunakan UID dari Firebase Authentication.
- Role default adalah `participant`.
- Role tidak dapat diubah oleh pengguna melalui aplikasi.

### 6.2 Collection Attendance Sessions

Path:

`attendance_sessions/{sessionId}`

Digunakan untuk menyimpan informasi sesi presensi.

Contoh data:

```json
{
  "title": "Workshop Flutter",
  "description": "Kegiatan pembelajaran Flutter",
  "location": "Laboratorium Komputer",
  "startAt": "timestamp",
  "endAt": "timestamp",
  "checkInOpensAt": "timestamp",
  "checkInOnTimeUntil": "timestamp",
  "checkInClosesAt": "timestamp",
  "checkOutOpensAt": "timestamp",
  "checkOutDueAt": "timestamp",
  "checkOutClosesAt": "timestamp",
  "status": "published",
  "createdBy": "admin_uid",
  "createdAt": "serverTimestamp",
  "updatedAt": "serverTimestamp"
}
```

Status sesi:

- `draft`
- `published`
- `cancelled`
- `completed`

Status waktu seperti upcoming, check-in open, checkout open, dan closed dapat dihitung dari jadwal sesi. Tidak perlu mengubah status database setiap kali waktu berganti.

### 6.3 Collection Attendance Records

Path:

`attendance_records/{sessionId_uid}`

Digunakan untuk menyimpan data presensi setiap peserta pada setiap sesi.

Satu peserta hanya boleh memiliki satu dokumen presensi untuk satu sesi.

Contoh data:

```json
{
  "sessionId": "session_001",
  "participantUid": "user_001",
  "participantName": "Ahmad",
  "checkInAt": "serverTimestamp",
  "checkInStatus": "on_time",
  "checkInPhotoPath": "attendance_photos/session_001/user_001/checkin.jpg",
  "checkOutAt": null,
  "checkOutStatus": "not_yet",
  "checkOutPhotoPath": null,
  "createdAt": "serverTimestamp",
  "updatedAt": "serverTimestamp"
}
```

Keterangan:

- `sessionId`: ID sesi yang diikuti.
- `participantUid`: UID peserta.
- `participantName`: nama peserta saat presensi sebagai snapshot informasi historis.
- `checkInAt`: waktu check-in.
- `checkInStatus`: status tepat waktu atau terlambat.
- `checkInPhotoPath`: lokasi penyimpanan foto check-in.
- `checkOutAt`: waktu check-out.
- `checkOutStatus`: status check-out.
- `checkOutPhotoPath`: lokasi penyimpanan foto checkout.

Nilai `serverTimestamp` merupakan gambaran penggunaan waktu server, bukan string biasa yang ditulis langsung ke database.

### 6.4 Firebase Database

Firebase Database digunakan untuk menyimpan file foto presensi.

Ketentuan:

- Foto diambil melalui kamera.
- Foto dikompres sebelum upload.
- Foto disimpan dalam format base64.
- Foto tidak dibuat publik.
- Lokasi penyimpanan foto disimpan sebagai `storagePath` di Firestore.
- Aplikasi mengambil akses foto melalui Firebase Database ketika diperlukan.
- Pengguna hanya dapat mengakses foto sesuai dengan hak aksesnya.

---

## 7. Arsitektur dan Struktur Project Flutter

Gunakan struktur project yang sederhana agar mudah dipahami oleh pemula.

```text
lib/
│
├── models/
│   ├── user_model.dart
│   ├── attendance_session_model.dart
│   └── attendance_record_model.dart
│
├── services/
│   ├── auth_service.dart
│   ├── firestore_service.dart
│   ├── storage_service.dart
│   └── permission_service.dart
│
├── wrappers/
│   └── auth_wrapper.dart
│
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── register_screen.dart
│   │
│   ├── home/
│   │   ├── admin_home_screen.dart
│   │   └── participant_home_screen.dart
│   │
│   ├── session/
│   │   ├── session_list_screen.dart
│   │   ├── session_detail_screen.dart
│   │   ├── session_form_screen.dart
│   │   └── session_monitor_screen.dart
│   │
│   ├── attendance/
│   │   ├── attendance_screen.dart
│   │   └── attendance_detail_screen.dart
│   │
│   ├── history/
│   │   └── history_screen.dart
│   │
│   └── profile/
│       └── profile_screen.dart
│
├── widgets/
│   ├── custom_button.dart
│   ├── custom_text_field.dart
│   ├── session_card.dart
│   └── attendance_status_badge.dart
│
├── utils/
│   ├── date_helper.dart
│   └── validators.dart
│
├── main.dart
└── firebase_options.dart
```

Ketentuan struktur:

- `models`: mendefinisikan bentuk dan konversi data.
- `services`: menangani komunikasi dengan Firebase dan layanan lainnya.
- `wrappers`: menangani status autentikasi dan pengarahan pengguna.
- `screens`: menyimpan halaman aplikasi.
- `widgets`: menyimpan komponen UI yang digunakan berulang.
- `utils`: menyimpan fungsi bantuan sederhana.
- `main.dart`: titik awal aplikasi.
- `firebase_options.dart`: konfigurasi Firebase yang sudah dihasilkan sebelumnya.

Jangan membuat terlalu banyak abstraksi atau pola arsitektur yang rumit. Prioritaskan keterbacaan dan kemudahan belajar.

---

## 8. Package Flutter

Package yang saat ini sudah terinstal:

| Package                | Fungsi                            |
| ---------------------- | --------------------------------- |
| intl                   | Format tanggal dan waktu          |
| image_picker           | Mengambil foto menggunakan kamera |
| firebase_core          | Inisialisasi Firebase             |
| firebase_auth          | Authentication                    |
| cloud_firestore        | Database Firestore                |
| firebase_database      | Realtime Database                 |
| permission_handler     | Pengelolaan izin perangkat        |
| flutter_image_compress | Kompresi foto                     |

Ketentuan:

- Periksa versi Flutter dan Dart yang sedang digunakan.
- Gunakan versi package yang kompatibel.
- Ikuti dokumentasi resmi package.
- Jangan mengganti versi package lain tanpa alasan teknis.
- Jangan menambahkan package tambahan apabila fitur dapat dibuat menggunakan package yang sudah tersedia.

Catatan: `firebase_database` sudah terinstal, tetapi tidak perlu digunakan pada versi pertama aplikasi. Cloud Firestore menjadi satu-satunya database utama untuk menghindari kompleksitas yang tidak dibutuhkan.

---

## 9. Keamanan dan Validasi

Keamanan merupakan bagian penting dalam pengembangan aplikasi.

Ketentuan:

1. Pengguna harus login sebelum mengakses halaman utama.
2. Akses halaman ditentukan berdasarkan role.
3. Peserta hanya boleh membaca profil dan riwayat presensinya sendiri.
4. Peserta tidak boleh membuat, mengubah, atau menghapus sesi.
5. Peserta tidak boleh mengubah role miliknya.
6. Admin memiliki hak akses pengelolaan sesi dan monitoring presensi.
7. Foto presensi hanya dapat diakses oleh pengguna yang berhak.
8. Password tidak boleh disimpan secara manual di Firestore.
9. API key dan konfigurasi Firebase yang sudah ada tidak boleh diubah sembarangan.
10. API key dan konfigurasi Firebase tidak boleh diupload ke publik/push ke github/gitlab/etc.
11. Jangan membuat Firestore Rules atau Database Rules yang mengizinkan semua pengguna membaca dan menulis seluruh data.

Validasi tambahan:

- Email harus menggunakan format yang benar.
- Password harus memenuhi ketentuan autentikasi.
- Jadwal sesi harus valid.
- Check-in tidak boleh dilakukan dua kali.
- Check-out harus didahului check-in.
- Peserta tidak boleh mengirim data presensi untuk UID pengguna lain.
- Peserta tidak dapat memanipulasi timestamp kehadiran melalui aplikasi.

**Catatan penting tentang kepercayaan data:** pengecekan waktu di UI saja tidak cukup untuk menjamin keabsahan presensi. Timestamp dan keputusan status presensi perlu menggunakan waktu server. Untuk penerapan yang lebih aman, validasi jadwal serta perubahan data presensi yang sensitif dilakukan melalui backend tepercaya, misalnya Cloud Functions. Firestore Rules dan Database Rules tetap harus membatasi akses data.

---

## 10. Ketentuan Teknis Pengembangan

Kode program harus memenuhi ketentuan berikut:

1. Kode dibuat sederhana dan mudah dipahami oleh pemula.
2. Menggunakan struktur file yang konsisten.
3. Memisahkan UI, model, dan service.
4. Tidak menumpuk seluruh logika di satu file.
5. Menggunakan reusable widgets untuk komponen yang digunakan berulang.
6. Memberikan komentar penjelas pada class, fungsi, dan logika penting.
7. Menggunakan dokumentasi resmi package.
8. Menggunakan penamaan variabel dan fungsi yang mudah dipahami.
9. Menangani loading, error, dan kondisi data kosong.
10. Memastikan tidak ada error setelah implementasi.
11. Menjalankan `flutter analyze` setelah setiap tahap pengembangan.
12. Tidak melakukan refactoring besar tanpa kebutuhan yang jelas.

---

## 11. Tahapan Development

Pengembangan dilakukan secara bertahap. Setiap fase harus selesai dan dievaluasi sebelum berpindah ke fase berikutnya.

### FASE 1 – ANALISIS PROJECT

**Tujuan:** Memahami kondisi project sebelum melakukan perubahan kode.

Aktivitas:

1. Menganalisis struktur folder project.
2. Memeriksa file dan kode yang sudah tersedia.
3. Memeriksa package dan versi yang digunakan.
4. Memeriksa integrasi Firebase.
5. Memeriksa apakah Firebase Authentication sudah dapat digunakan.
6. Memeriksa konfigurasi Firestore.
7. Memeriksa kebutuhan Firebase Database.
8. Memeriksa struktur database yang sudah ada.
9. Mengidentifikasi kebutuhan fitur.
10. Mengidentifikasi potensi masalah teknis dan keamanan.
11. Membuat rencana pengembangan secara bertahap.

**Output:**

- Laporan analisis project.
- Daftar fitur yang akan dibuat.
- Daftar file yang perlu ditambahkan atau diubah.
- Daftar package tambahan.
- Rekomendasi struktur database.
- Identifikasi kebutuhan konfigurasi Firebase.
- Roadmap development.

**Ketentuan utama:**

Jangan menulis, membuat, menghapus, atau mengubah file kode apa pun pada fase ini. Jangan mengubah konfigurasi Firebase. Berikan hasil analisis terlebih dahulu untuk ditinjau.

### FASE 2 – PEMBUATAN UI

**Tujuan:** Membuat seluruh tampilan aplikasi berdasarkan kebutuhan UI/UX.

Aktivitas:

1. Membuat Login Screen.
2. Membuat Register Screen.
3. Membuat Dashboard Admin.
4. Membuat Dashboard Participant.
5. Membuat halaman daftar sesi.
6. Membuat detail sesi.
7. Membuat form tambah dan edit sesi.
8. Membuat halaman check-in dan check-out.
9. Membuat halaman History.
10. Membuat halaman Profile.
11. Membuat reusable widgets.
12. Menambahkan navigasi sesuai role.

Ketentuan:

- Gunakan data dummy.
- Jangan mengintegrasikan Firebase terlebih dahulu.
- Fokus pada desain, layout, dan navigasi.
- Pastikan seluruh halaman dapat ditampilkan.
- Gunakan loading, empty, dan error state sebagai bagian dari desain.

**Output:**\
Aplikasi memiliki tampilan dan navigasi yang lengkap menggunakan data dummy.

### FASE 3 – FIREBASE AUTHENTICATION

**Tujuan:** Mengintegrasikan autentikasi dan pengelolaan akun pengguna.

Aktivitas:

1. Memastikan Firebase sudah terhubung.
2. Mengimplementasikan registrasi email dan password.
3. Membuat profil pengguna di Firestore.
4. Mengimplementasikan login.
5. Mengimplementasikan logout.
6. Mengimplementasikan persistensi sesi login.
7. Membaca data profil pengguna.
8. Membuat Auth Wrapper.
9. Mengarahkan pengguna berdasarkan role.
10. Mengimplementasikan edit profil.
11. Menangani loading dan error.

Ketentuan:

- Gunakan `firebase_auth`.
- Gunakan `cloud_firestore`.
- Pisahkan service, model, dan halaman UI.
- Role default adalah `participant`.
- Penetapan admin harus melalui proses tepercaya.
- Jangan mengubah konfigurasi Firebase tanpa arahan.
- Terapkan pembatasan akses data.

**Output:**\
Pengguna sudah dapat register, login, logout, mempertahankan sesi login, dan melihat profil sesuai role.

**Pengujian:**

- Registrasi akun baru.
- Login menggunakan akun yang benar.
- Login menggunakan password yang salah.
- Menutup dan membuka kembali aplikasi.
- Menguji pengarahan role admin dan participant.
- Menguji edit profil.

### FASE 4 – SESSION MANAGEMENT DAN ATTENDANCE

**Tujuan:** Mengimplementasikan fitur utama aplikasi presensi.

Fase ini dibagi menjadi beberapa subfase.

**4A. Pengelolaan Sesi oleh Admin**

Aktivitas:

1. Membuat fitur tambah sesi.
2. Membuat fitur edit sesi.
3. Menyimpan data sesi ke Firestore.
4. Mengatur waktu check-in dan check-out.
5. Mengatur status sesi.
6. Menampilkan daftar sesi yang sudah dibuat.
7. Mengimplementasikan validasi waktu.

Output: Admin sudah dapat membuat dan mengelola sesi presensi.

**4B. Daftar Sesi untuk Participant**

Aktivitas:

1. Mengambil data sesi dari Firestore.
2. Menampilkan sesi yang dipublikasikan.
3. Membuat detail sesi.
4. Menampilkan informasi waktu.
5. Menampilkan status sesi.
6. Menampilkan tombol check-in atau checkout sesuai kondisi.

Output: Peserta dapat melihat dan memilih sesi presensi.

**4C. Pengambilan dan Upload Foto**

Aktivitas:

1. Mengakses kamera perangkat.
2. Menangani izin kamera.
3. Mengambil foto.
4. Menampilkan preview foto.
5. Mengompres foto.
6. Mengunggah foto ke Firebase Database.
7. Mengambil referensi lokasi foto.
8. Menangani kegagalan upload.

Output: Foto berhasil diunggah ke Firebase Database dan dapat ditampilkan kembali oleh pengguna yang memiliki akses.

**4D. Implementasi Check-in dan Check-out**

Aktivitas:

1. Membuat fungsi check-in.
2. Memvalidasi jadwal check-in.
3. Menyimpan waktu check-in menggunakan waktu server.
4. Menentukan status tepat waktu atau terlambat.
5. Membuat fungsi checkout.
6. Memastikan peserta sudah check-in.
7. Memvalidasi jadwal checkout.
8. Menyimpan waktu checkout.
9. Menangani peserta yang belum checkout.
10. Mencegah presensi ganda.

Output: Peserta dapat melakukan check-in dan checkout dengan foto.

**4E. History dan Monitoring Admin**

Aktivitas:

1. Menampilkan riwayat presensi pribadi.
2. Menampilkan foto check-in dan checkout.
3. Menampilkan status presensi.
4. Menampilkan daftar presensi peserta berdasarkan sesi.
5. Menampilkan peserta yang terlambat.
6. Menampilkan peserta yang belum checkout.
7. Menampilkan detail presensi peserta.

Output: Peserta dapat melihat riwayat pribadi dan admin dapat memonitor seluruh presensi dalam sesi yang dikelolanya.

### FASE 5 – SECURITY, TESTING, DAN FINALISASI

**Tujuan:** Memastikan aplikasi berfungsi dengan baik dan pembatasan akses sudah diterapkan.

Aktivitas:

1. Memeriksa Firestore Security Rules.
2. Memeriksa Firebase Database Security Rules.
3. Menguji hak akses admin dan participant.
4. Menguji validasi check-in dan checkout.
5. Menguji kondisi keterlambatan.
6. Menguji kondisi peserta belum checkout.
7. Menguji kegagalan koneksi internet.
8. Menguji upload foto.
9. Menguji data kosong.
10. Menjalankan `flutter analyze`.
11. Memperbaiki error dan warning yang relevan.
12. Melakukan pengujian keseluruhan aplikasi.

**Output:**\
Aplikasi Smart Attendance dapat digunakan dengan seluruh fitur utama berjalan sesuai kebutuhan dan hak akses pengguna terlindungi.

---

## 12. Acceptance Criteria (Kriteria Keberhasilan)

Project dinyatakan berhasil apabila:

| No. | Kriteria         | Hasil yang Diharapkan                                        |
| --- | ---------------- | ------------------------------------------------------------ |
| 1   | Registrasi       | Pengguna dapat membuat akun                                  |
| 2   | Login            | Pengguna dapat login menggunakan Firebase Auth               |
| 3   | Persistensi      | Status login tetap tersimpan setelah aplikasi dibuka kembali |
| 4   | Role             | Pengguna diarahkan ke dashboard sesuai role                  |
| 5   | Profil           | Pengguna dapat melihat dan mengubah profil yang diizinkan    |
| 6   | Admin Session    | Admin dapat membuat dan mengelola sesi                       |
| 7   | Daftar Sesi      | Peserta dapat melihat sesi yang dipublikasikan               |
| 8   | Check-in         | Peserta dapat check-in menggunakan foto                      |
| 9   | Check-out        | Peserta dapat checkout menggunakan foto                      |
| 10  | Late Status      | Sistem dapat mengidentifikasi peserta terlambat              |
| 11  | Missing Checkout | Sistem dapat menampilkan peserta yang belum checkout         |
| 12  | History          | Peserta dapat melihat riwayat presensi pribadi               |
| 13  | Monitoring       | Admin dapat melihat presensi seluruh peserta dalam sesi      |
| 14  | Security         | Peserta tidak dapat mengakses data peserta lain              |
| 15  | Validation       | Sistem mencegah presensi ganda                               |

---

## 13. Batasan Project Versi 1.0

Agar pembelajaran tetap fokus dan dapat diselesaikan secara bertahap, fitur berikut belum menjadi bagian dari versi pertama:

1. Presensi menggunakan GPS atau geolocation.
2. Pembatasan presensi berdasarkan radius lokasi.
3. Presensi menggunakan QR Code.
4. Pengenalan wajah atau face recognition.
5. Push notification.
6. Export laporan ke Excel atau PDF.
7. Multi-level admin dan pengaturan hak akses yang kompleks.
8. Pengelolaan banyak organisasi atau perusahaan.

Fitur-fitur tersebut dapat dikembangkan sebagai project lanjutan.

---

## 14. Ketentuan Workflow Penggunaan AI (Antigravity)

Antigravity digunakan sebagai AI coding assistant untuk membantu pengembangan aplikasi.

AI harus bekerja mengikuti PRD ini dan tidak boleh langsung mengimplementasikan seluruh fitur sekaligus.

Ketentuan:

1. Baca dan pahami seluruh PRD sebelum memulai pekerjaan.
2. Analisis project terlebih dahulu.
3. Jangan mengubah konfigurasi Firebase yang sudah tersedia.
4. Jangan menghapus kode atau file yang sudah ada tanpa alasan yang jelas.
5. Implementasikan aplikasi berdasarkan fase.
6. Selesaikan satu fase sebelum melanjutkan ke fase berikutnya.
7. Jelaskan tujuan dan alur setiap fitur yang dibuat.
8. Jelaskan file baru dan file yang diubah.
9. Jelaskan hubungan antara UI, model, service, dan Firebase.
10. Berikan komentar pada logika kode penting agar mudah dipelajari.
11. Gunakan dokumentasi resmi package.
12. Jalankan `flutter analyze` setelah implementasi setiap fase.
13. Perbaiki error yang ditemukan sebelum melanjutkan.
14. Jangan membuat asumsi terhadap konfigurasi Firebase yang belum diketahui.
15. Apabila membutuhkan perubahan pengaturan Firebase, jelaskan langkah yang harus dilakukan pengguna terlebih dahulu.

### Format Laporan Setiap Fase

Setelah menyelesaikan setiap fase, berikan laporan dengan format berikut:

**1. Tujuan Fase**

Menjelaskan tujuan pengembangan yang sedang dilakukan.

**2. Pekerjaan yang Dilakukan**

Menjelaskan fitur atau bagian yang sudah dibuat.

**3. File yang Dibuat atau Diubah**

Menampilkan daftar file beserta fungsi masing-masing.

**4. Cara Kerja**

Menjelaskan alur program dengan bahasa sederhana agar mudah dipelajari.

**5. Pengaturan Firebase**

Menjelaskan apabila ada konfigurasi atau pengaturan Firebase yang harus dilakukan.

**6. Pengujian**

Menjelaskan cara menguji fitur yang sudah dibuat.

**7. Hasil Analisis**

Menampilkan hasil `flutter analyze` dan menjelaskan apabila terdapat error atau warning.

**8. Status Fase**

Menjelaskan apakah fase sudah selesai dan siap dilanjutkan atau masih membutuhkan perbaikan.

---

# 15. PROMPT AWAL UNTUK ANTIGRAVITY

Gunakan prompt berikut ketika memulai project dengan Antigravity.

**Prompt Fase 1 – Analisis Project:**

Baca dan pahami terlebih dahulu dokumen PRD Smart Attendance yang saya berikan.

Saya ingin mengembangkan aplikasi presensi menggunakan Flutter dan Firebase. Project ini merupakan project pembelajaran sehingga kode harus sederhana, mudah dipahami, dan sesuai dokumentasi resmi package.

Saat ini saya sudah memiliki project Flutter dan beberapa package Firebase yang sudah terinstal.

Untuk tahap pertama, saya hanya ingin melakukan ANALISIS PROJECT.

Tugas kamu:

1. Periksa seluruh struktur folder dan file project.
2. Periksa kode yang sudah tersedia.
3. Periksa package dan versi yang sedang digunakan.
4. Periksa konfigurasi Firebase yang sudah ada.
5. Periksa apakah Firebase Authentication sudah siap digunakan.
6. Periksa apakah Cloud Firestore sudah terintegrasi.
7. Identifikasi kebutuhan Firebase Database untuk menyimpan foto presensi.
8. Bandingkan kondisi project saat ini dengan kebutuhan dalam PRD.
9. Identifikasi file yang perlu dibuat atau dimodifikasi pada setiap fase.
10. Identifikasi kebutuhan database, struktur collection, dan field.
11. Identifikasi potensi masalah teknis dan keamanan.
12. Buat roadmap implementasi secara bertahap.

ATURAN PENTING:

- Jangan menulis kode.
- Jangan mengubah file apa pun.
- Jangan membuat file baru.
- Jangan menghapus file.
- Jangan mengubah konfigurasi Firebase.
- Jangan menginstal atau menghapus package.
- Jangan mengubah struktur folder project.

Saya ingin melihat hasil analisis terlebih dahulu sebelum memberikan persetujuan untuk memulai implementasi.

Sampaikan hasil analisis menggunakan bahasa Indonesia yang sederhana, terstruktur, dan mudah dipahami oleh seorang pemula Flutter.

Setelah analisis selesai, berhenti dan tunggu instruksi saya untuk melanjutkan ke fase berikutnya.

---

**Akhir Dokumen PRD – Smart Attendance Versi 1.0**
