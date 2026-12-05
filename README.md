# 🏋️ FitManage — Sistem Manajemen Keanggotaan & Operasional Gym

**UAS Pemrograman Berorientasi Objek (SYS61516) — Semester Gasal 2026/2027**  
Program Studi S1 Sistem Informasi, Fakultas Ilmu Komputer — Universitas Singaperbangsa Karawang

---

## 👥 Identitas Kelompok

* **Kelas:** 3A
* **Kelompok:** 09

| No | Nama Lengkap | NIM |
| :--- | :--- | :--- |
| 1 | Mukhlash Hisyam | 2510631250040 |
| 2 | Aqila Maulana Ikhsan | 2510631250025 |

---

## 📌 Tema Proyek yang Dipilih

**Tema 2: Sistem Keanggotaan & Booking Gym / Fitness Center**

---

## 📖 Deskripsi Singkat Aplikasi

**FitManage** adalah aplikasi desktop berbasis **Java Swing** dengan tampilan antarmuka *Dark Mode* modern (FlatLaf) yang terintegrasi dengan basis data relasional **PostgreSQL (Supabase)** menggunakan **JDBC**. Aplikasi ini dirancang untuk mendigitalisasi pengelolaan operasional pusat kebugaran (*gym*), meliputi:

* **Dashboard Analitik Real-Time:** Kartu ringkasan KPI (Total Member, Member VIP/PT, Check-In Hari Ini, dan Pendapatan), grafik tren kunjungan/pendaftaran, serta tabel aktivitas *check-in* terbaru.
* **Manajemen Member (CRUD):** Pendaftaran member baru dengan pembuatan ID otomatis (`MEM-xxx`), validasi nomor HP unik, pembaruan data profil, serta penghapusan berbasis *Soft Delete* untuk menjaga integritas riwayat transaksi.
* **Presensi Check-In Harian:** Pencatatan kehadiran harian dengan validasi satu kali *check-in* per hari dan pengurangan sisa sesi otomatis khusus paket *Personal Trainer*.
* **Transaksi & Perpanjangan Paket:** Perhitungan biaya otomatis berdasarkan jenis paket dan durasi langganan yang langsung memperbarui masa aktif member di database.
* **Manajemen Personal Trainer & Jadwal Kelas:** Pengelolaan data pelatih serta penjadwalan kelas latihan dengan deteksi jadwal bentrok.

### Penerapan 4 Pilar PBO
1. **Encapsulation:** Pembatasan akses atribut menggunakan modifier `private` dan `protected` pada kelas model (seperti `Member`) yang diakses melalui method *Getter* dan *Setter*.
2. **Inheritance:** Pewarisan atribut dan perilaku dari kelas induk `Member` ke kelas turunan `MemberRegular`, `MemberVIP`, dan `PersonalTrainer` menggunakan kata kunci `extends` serta `super()`.
3. **Polymorphism:** Penerapan *Method Overriding* (`@Override`) pada method `getJenisMember()`, `getHargaPerBulan()`, `getBenefit()`, dan `getInfoTambahan()`, serta pengelolaan koleksi objek turunan dalam satu `List<Member>` dan pengecekan tipe melalui `instanceof`.
4. **Abstraction:** Penggunaan `abstract class Member` sebagai kerangka dasar objek member serta `interface` pada lapisan DAO (`MemberDAO`, dll.) untuk memisahkan kontrak operasi data dari implementasi query SQL.

---

## ⚙️ Kebutuhan Sistem (System Requirements)

* **Bahasa Pemrograman:** Java (JDK 26 — `2026-03-17`)
* **GUI Framework & Library:** Java Swing, FlatLaf (`flatlaf.jar`)
* **DBMS & Konektor:** PostgreSQL (Cloud-hosted via Supabase) & PostgreSQL JDBC Driver (`postgresql.jar`)
* **Sistem Operasi:** Windows / Linux / macOS yang mendukung Java Runtime Environment (JRE/JDK 26)

---

## 📂 Struktur Direktori Repositori

```text
UAS-PBO-Java-3A-Kelompok09/
├── src/                  # Kode sumber proyek Java lengkap beserta struktur package (fitmanage & fitmanage.dao)
├── database/             # Skrip SQL (.sql) struktur tabel relasional beserta data awal (dummy data)
├── docs/                 # Dokumen Laporan Akhir (.pdf) dan gambar Class Diagram resolusi tinggi
├── release/              # Berkas aplikasi siap jalan (FitManage.jar) beserta folder library pendukung (lib/)
└── README.md             # Dokumentasi utama repositori

---
**Kolaborator GitHub:** @myyluck & @amikhsan

