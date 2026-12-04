-- ============================================================================
-- DATABASE DUMP: FitManage — Sistem Manajemen Keanggotaan & Operasional Gym
-- DBMS Target    : PostgreSQL (Supabase)
-- Kelompok       : Kelas 3A - Kelompok 09
-- ============================================================================

-- Bersihkan tabel lama jika skrip dijalankan ulang
DROP TABLE IF EXISTS transaksi CASCADE;
DROP TABLE IF EXISTS presensi CASCADE;
DROP TABLE IF EXISTS jadwal_kelas CASCADE;
DROP TABLE IF EXISTS trainer CASCADE;
DROP TABLE IF EXISTS member CASCADE;

-- ----------------------------------------------------------------------------
-- 1. Tabel Member
-- ----------------------------------------------------------------------------
CREATE TABLE member (
    id VARCHAR(20) PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    no_telepon VARCHAR(20) NOT NULL UNIQUE,
    tipe_member VARCHAR(50) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Aktif',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- 2. Tabel Personal Trainer
-- ----------------------------------------------------------------------------
CREATE TABLE trainer (
    id BIGSERIAL PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    no_telepon VARCHAR(20) NOT NULL UNIQUE,
    spesialisasi VARCHAR(100) NOT NULL,
    status_tersedia VARCHAR(20) NOT NULL DEFAULT 'Aktif'
);

-- ----------------------------------------------------------------------------
-- 3. Tabel Jadwal Kelas
-- ----------------------------------------------------------------------------
CREATE TABLE jadwal_kelas (
    id BIGSERIAL PRIMARY KEY,
    nama_kelas VARCHAR(100) NOT NULL,
    instruktur VARCHAR(100) NOT NULL,
    hari VARCHAR(20) NOT NULL,
    jam_mulai TIME NOT NULL,
    durasi_menit INT NOT NULL,
    kapasitas INT NOT NULL,
    peserta INT NOT NULL DEFAULT 0
);

-- ----------------------------------------------------------------------------
-- 4. Tabel Presensi (Check-In Harian)
-- ----------------------------------------------------------------------------
CREATE TABLE presensi (
    id BIGSERIAL PRIMARY KEY,
    member_id VARCHAR(20) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_presensi_member FOREIGN KEY (member_id)
        REFERENCES member(id) ON UPDATE CASCADE ON DELETE RESTRICT
);

-- ----------------------------------------------------------------------------
-- 5. Tabel Transaksi Paket
-- ----------------------------------------------------------------------------
CREATE TABLE transaksi (
    id VARCHAR(20) PRIMARY KEY,
    member_id VARCHAR(20) NOT NULL,
    durasi_bulan INT NOT NULL,
    jenis VARCHAR(50) NOT NULL,
    total BIGINT NOT NULL,
    metode VARCHAR(30) NOT NULL,
    status VARCHAR(20) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_transaksi_member FOREIGN KEY (member_id)
        REFERENCES member(id) ON UPDATE CASCADE ON DELETE RESTRICT
);

-- ============================================================================
-- DATA AWAL (DUMMY DATA) UNTUK PENGUJIAN APLIKASI
-- ============================================================================

INSERT INTO member (id, nama, no_telepon, tipe_member, status, created_at) VALUES
('MEM-001', 'Budi Santoso', '081234567801', 'Member Regular', 'Aktif', '2026-10-05 09:15:00'),
('MEM-002', 'Siti Aminah', '081234567802', 'Member VIP', 'Aktif', '2026-10-18 14:20:00'),
('MEM-003', 'Dimas Pratama', '081234567803', 'Personal Trainer', 'Aktif', '2026-11-02 10:05:00'),
('MEM-004', 'Nadia Putri', '081234567804', 'Member VIP', 'Aktif', '2026-11-15 16:45:00'),
('MEM-005', 'Rizky Ramadhan', '081234567805', 'Member Regular', 'Nonaktif', '2026-09-10 11:00:00');

INSERT INTO trainer (nama, no_telepon, spesialisasi, status_tersedia) VALUES
('Rina Marlina', '085711223301', 'Zumba & Aerobic', 'Aktif'),
('Ade Rai', '085711223302', 'Bodybuilding & Strength', 'Aktif'),
('Kevin Sanjaya', '085711223303', 'Cardio & HIIT', 'Tidak Aktif');

INSERT INTO jadwal_kelas (nama_kelas, instruktur, hari, jam_mulai, durasi_menit, kapasitas, peserta) VALUES
('Morning Zumba', 'Rina Marlina', 'Senin', '08:00:00', 60, 20, 14),
('Hypertrophy Strength', 'Ade Rai', 'Rabu', '16:30:00', 90, 15, 12),
('Evening HIIT Burn', 'Kevin Sanjaya', 'Jumat', '18:30:00', 45, 18, 10);

INSERT INTO presensi (member_id, created_at) VALUES
('MEM-001', '2026-11-28 08:12:00'),
('MEM-002', '2026-12-01 09:30:00'),
('MEM-003', '2026-12-02 17:05:00'),
('MEM-001', '2026-12-03 07:50:00'),
('MEM-004', '2026-12-04 08:15:00');

INSERT INTO transaksi (id, member_id, durasi_bulan, jenis, total, metode, status, created_at) VALUES
('TRX-001', 'MEM-001', 3, 'Perpanjangan', 450000, 'QRIS', 'Lunas', '2026-10-05 09:20:00'),
('TRX-002', 'MEM-002', 6, 'Perpanjangan', 1500000, 'Transfer Bank', 'Lunas', '2026-10-18 14:25:00'),
('TRX-003', 'MEM-003', 3, 'Perpanjangan', 1200000, 'QRIS', 'Lunas', '2026-11-02 10:10:00'),
('TRX-004', 'MEM-004', 3, 'Perpanjangan', 800000, 'Tunai', 'Lunas', '2026-11-15 16:50:00');