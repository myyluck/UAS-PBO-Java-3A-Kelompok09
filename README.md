# FitManage — Sistem Manajemen Keanggotaan & Operasional Gym

Proyek Ujian Akhir Semester mata kuliah **Pemrograman Berorientasi Objek** — Semester Gasal 2026/2027  
Program Studi Sistem Informasi, Fakultas Ilmu Komputer, Universitas Singaperbangsa Karawang.

---

## Identitas Kelompok

| Keterangan | Detail |
| :--- | :--- |
| **Kelompok / Kelas** | Kelompok 09 — Kelas 3A |
| **Dosen Pengampu** | Taufik Ridwan |
| **Repositori** | `UAS-PBO-Java-3A-Kelompok09` |
| **Anggota 1** | Mukhlash Hisyam (`2510631250040`) — [@myyluck](https://github.com/myyluck) |
| **Anggota 2** | Ikhsan (`2510631250025`) — [@amikhsan](https://github.com/amikhsan) |

---

## Tema Proyek

**Sistem Manajemen Keanggotaan & Operasional Pusat Kebugaran (Gym)** — digitalisasi pencatatan data member, paket keanggotaan, jadwal latihan bersama *personal trainer*, presensi harian (*check-in*), dan rekapitulasi pembayaran.

---

## Deskripsi Singkat & Fitur Utama

**FitManage** adalah aplikasi desktop berbasis **Java Swing** dengan antarmuka modern (*dark mode*) yang terhubung ke basis data **PostgreSQL (Supabase)** melalui **JDBC**. Aplikasi ini dirancang untuk menggantikan pencatatan manual di pusat kebugaran agar status masa aktif member, jadwal sesi latihan, hingga arus kas pembayaran terpantau secara *real-time* dalam satu dasbor terpusat.

| Modul | Deskripsi Fungsional |
| :--- | :--- |
| **Dashboard Analitik** | Menampilkan ringkasan metrik operasional (*Total Member*, *Check-In Hari Ini*, pendapatan), daftar aktivitas *check-in* terbaru, serta visualisasi grafik garis (`LineChartPanel`) dan diagram lingkaran (`PieChartPanel`). |
| **Manajemen Member** | Pengelolaan data anggota gym (tambah, ubah, hapus, pencarian data) beserta pemilihan paket keanggotaan dan pemantauan status aktif. |
| **Presensi (*Check-In*)** | Pencatatan kehadiran harian member ke area gym yang tervalidasi dengan status keanggotaan aktif. |
| **Penjadwalan Trainer** | Pengaturan data *personal trainer* dan penjadwalan sesi latihan antara member dengan pelatih. |
| **Transaksi Pembayaran** | Pencatatan pembayaran paket keanggotaan maupun sesi latihan yang otomatis terintegrasi ke laporan keuangan dasbor. |

---

## Penerapan Konsep & Arsitektur PBO

### 1. Empat Pilar Pemrograman Berorientasi Objek

| Pilar PBO | Implementasi dalam FitManage |
| :--- | :--- |
| **Encapsulation** | Seluruh kelas entitas/model (`Member`, `Trainer`, `Jadwal`, `Presensi`, `Transaksi`) menerapkan atribut `private` dengan akses terkontrol melalui *getter* dan *setter*. |
| **Inheritance** | Pewarisan komponen antarmuka Swing (`JFrame` dan `JPanel`) pada `Dashboard`, panel grafik kustom (`LineChartPanel`, `PieChartPanel`), serta struktur tabel pada `ThemeUI`. |
| **Polymorphism** | *Method overriding* pada penggambaran komponen grafik (`paintComponent(Graphics g)`), implementasi metode kontrak DAO di setiap kelas `*DAOImpl`, serta pembaruan tampilan dinamis melalui *callback* listener. |
| **Abstraction** | Pemisahan kontrak akses basis data dari implementasi SQL menggunakan *interface* (`MemberDAO`, `PresensiDAO`, `JadwalDAO`, `TrainerDAO`, `TransaksiDAO`) serta kontrak *listener* pada `DataStore.Listener`. |

### 2. Pola Desain (*Design Pattern*)

* **Singleton Pattern (`DataStore`)**: Menjamin hanya ada satu instans penyimpanan memori terpusat selama aplikasi berjalan melalui pemanggilan `DataStore.getInstance()`.
* **Observer Pattern (`DataStore.Listener`)**: Menghubungkan `DataStore` dengan komponen `Dashboard` sehingga tabel aktivitas dan grafik statistik otomatis diperbarui setiap kali terjadi penambahan atau perubahan data.
* **Data Access Object / DAO Pattern (`fitmanage.dao`)**: Memisahkan seluruh kueri SQL JDBC dari lapisan antarmuka ke dalam pasangan *interface* (`*DAO`) dan kelas implementasi (`*DAOImpl`).

---

## Kebutuhan Sistem

| Komponen | Spesifikasi / Versi |
| :--- | :--- |
| **Java Development Kit (JDK)** | JDK 17 atau versi lebih baru |
| **Database Management System** | PostgreSQL 15+ (mendukung PostgreSQL lokal maupun Supabase Cloud) |
| **Driver Koneksi** | PostgreSQL JDBC Driver (`postgresql-*.jar`) |
| **IDE (Opsional)** | Visual Studio Code (Extension Pack for Java) / Apache NetBeans |

---

## Langkah Menjalankan Program

### 1. Persiapan Basis Data
1. Buat database baru di PostgreSQL lokal (via pgAdmin/psql) atau buka **SQL Editor** pada proyek **Supabase**.
2. Impor dan jalankan skrip struktur tabel beserta data awal yang tersedia di dalam folder `database/`.
3. Pastikan konfigurasi *host*, *port*, nama database, *username*, dan *password* pada kelas koneksi JDBC sudah sesuai dengan kredensial PostgreSQL/Supabase Anda.

### 2a. Menjalankan Melalui File Executable (`.jar`)
1. Buka folder `release/` pada repositori ini dan pastikan berkas `.jar` beserta pustaka pendukungnya (`lib/`) berada dalam satu direktori yang sesuai.
2. Buka terminal/CMD pada folder `release/`, lalu jalankan perintah:
   ```bash
   java -jar FitManage.jar
   ```
   *(Sesuaikan nama berkas `.jar` jika berbeda).*

### 2b. Menjalankan Melalui Source Code
1. Buka folder proyek `UAS-PBO-Java-3A-Kelompok09` menggunakan **Visual Studio Code** atau **NetBeans**.
2. Pastikan pustaka `postgresql-*.jar` sudah terdaftar di *Referenced Libraries / Classpath*.
3. Jalankan kelas utama (*Main Class*) pada paket `fitmanage` untuk membuka jendela `Dashboard`.

---

## Struktur Repositori

```text
UAS-PBO-Java-3A-Kelompok09/
├── README.md                     ← Dokumentasi utama repositori
├── database/                     ← Skrip SQL struktur tabel & data awal (dummy data)
├── docs/
│   ├── Class_Diagram_FitManage.png
│   └── Laporan Akhir_PemrogramanBerbasisObjek_Fitmanage.pdf
├── release/                      ← Berkas aplikasi siap jalan (.jar) & library pendukung
└── src/
    └── fitmanage/                ← Kode sumber utama (UI, Model, DataStore, & paket dao)
```
