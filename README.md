# 🏛️ UIN Inventory - Campus Asset Management System

**UIN Inventory** adalah aplikasi manajemen aset berbasis *mobile* dan *web* yang dirancang khusus untuk **UIN Imam Bonjol Padang**. Aplikasi ini mendigitalisasi proses peminjaman dan pengembalian barang inventaris (seperti Proyektor, Kabel HDMI, dll) di bagian Tata Usaha (TU).

Aplikasi ini dibangun menggunakan **Flutter** dan mendukung responsivitas penuh serta kompatibilitas lintas platform (Android & Web).

---

## 📸 Tampilan Aplikasi (Screenshots)

*(Silakan ganti bagian ini dengan screenshot aplikasi Anda nanti)*

| Halaman Login | Dashboard Admin | Dashboard Mahasiswa | Form Peminjaman |
|:---:|:---:|:---:|:---:|
| ![Login](path/to/login.png) | ![Admin](path/to/admin.png) | ![Student](path/to/student.png) | ![Form](path/to/form.png) |

---

## 🚀 Fitur Utama

Aplikasi ini memiliki dua peran pengguna (*Role*) dengan fitur yang berbeda:

### 👨‍💼 Admin (Tata Usaha)
* **Dashboard Statistik Real-time:** Melihat Total Item, Total Stok, dan Peringatan *Low Stock* (Stok < 2).
* **Manajemen Barang (CRUD):**
    * Menambah barang baru (Upload foto dari Galeri/File).
    * Mengedit informasi barang dan stok.
    * Menghapus barang.
* **Monitoring Peminjaman:** Melihat siapa yang sedang meminjam barang, lokasi ruangan, dan status pengembalian.
* **Filter Cerdas:** Memfilter tampilan berdasarkan kategori stok (Semua, Terbanyak, atau *Low Stock*).

### 🎓 Mahasiswa
* **Katalog Barang:** Melihat daftar barang yang tersedia beserta status stoknya.
* **Peminjaman Digital:**
    * Mengisi form peminjaman (Ruangan, Jam).
    * **Wajib Upload Foto KTP/KTM** sebagai jaminan keamanan.
* **Pengembalian Barang:**
    * Melakukan pengembalian mandiri melalui aplikasi.
    * **Wajib Upload Bukti Foto** kondisi barang saat dikembalikan.
* **Riwayat (History):** Melihat log peminjaman yang sedang aktif maupun yang sudah selesai.

---

## 🛠️ Teknologi yang Digunakan

* **Framework:** [Flutter](https://flutter.dev/) (Dart)
* **Platform Support:** Android & Web (Chrome/Edge).
* **State Management:** `setState` (Local State).
* **Data Storage:** `DummyDB` (In-Memory Storage - Data reset saat aplikasi di-restart).
* **Plugins Utama:**
    * `image_picker`: Untuk mengambil foto dari Kamera/Galeri.
    * `google_fonts`: Menggunakan font *Poppins* agar desain modern.
    * `intl`: (Opsional) Untuk format tanggal/waktu.

---

## ⚙️ Persyaratan Sistem (Prerequisites)

Sebelum menjalankan aplikasi, pastikan laptop Anda sudah terinstal:

1.  **Flutter SDK** (Versi Stable terbaru).
2.  **Visual Studio Code** atau Android Studio.
3.  **Java JDK 17** (Wajib untuk Gradle terbaru).
    * *Note: Jika menggunakan Java 8, build akan error.*

---

## 📥 Cara Instalasi & Menjalankan

Ikuti langkah berikut untuk menjalankan proyek ini di mesin lokal Anda:

1.  **Clone atau Download** repositori ini.
2.  Buka terminal di dalam folder proyek.
3.  **Bersihkan Cache & Install Dependencies:**
    ```bash
    flutter clean
    flutter pub get
    ```
4.  **Jalankan Aplikasi:**
    * Untuk Android (Pastikan Emulator/HP tercolok):
        ```bash
        flutter run
        ```
    * Untuk Web (Chrome/Edge):
        ```bash
        flutter run -d chrome
        ```

---

## 🔑 Akun Demo (Login Credentials)

Gunakan akun berikut untuk masuk ke dalam sistem:

### 1. Akun Admin
* **Email:** `admin@gmail.com`
* **Password:** `admin123`

### 2. Akun Mahasiswa
* **NIM:** `2317020018`
* **Password:** `mhs123`

---

## 📂 Struktur Proyek

## 📂 Struktur Proyek

Struktur folder disusun rapi untuk memudahkan pengembangan dan pemeliharaan (*maintainability*):

```text
lib/
├── models/                 # Definisi Struktur Data
│   └── data_dummy.dart     # Database Sementara (Simulasi Backend)
│
├── screens/                # Halaman Antarmuka (UI)
│   ├── admin/              # Modul Khusus Admin
│   │   ├── dashboard_admin.dart
│   │   └── form_barang_screen.dart
│   │
│   ├── student/            # Modul Khusus Mahasiswa
│   │   └── dashboard_student.dart
│   │
│   ├── landing_screen.dart # Halaman Awal (Splash)
│   ├── login_screen.dart   # Halaman Autentikasi
│   └── register_screen.dart# Halaman Pendaftaran
│
├── widgets/                # Komponen UI yang Reusable (Dipakai Ulang)
│   └── custom_textfield.dart
│
└── main.dart               # Titik Masuk Aplikasi (Entry Point)

## ⚠️ Catatan Penting

Aplikasi ini menggunakan **Penyimpanan Sementara (DummyDB)** untuk keperluan demonstrasi tugas/skripsi.
* Data barang, user, dan transaksi disimpan di dalam RAM.
* **Jika aplikasi ditutup penuh (Kill App) atau di-restart, data baru akan hilang** dan kembali ke data default (Hardcoded).
* Aplikasi sudah dilengkapi logika `kIsWeb` sehingga aman dijalankan di Browser tanpa error saat upload gambar.

---

