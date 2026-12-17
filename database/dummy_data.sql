-- ==========================================
-- DATA DUMMY AWAL: db_pemadaman_listrik
-- ==========================================

-- 1. Data Dummy Gardu (4 Wilayah Gardu)
INSERT INTO tb_gardu (id_gardu, kode_gardu, nama_gardu, lokasi_gardu, cakupan_area, status_gardu) VALUES
('GD-001', 'PNK-01', 'Gardu Panakkukang', 'Kec. Panakkukang', 'Jl. Pengayoman, Jl. Boulevard, Jl. Adhyaksa', 'Terjadwal Padam'),
('GD-002', 'TMN-02', 'Gardu Tamalanrea', 'Kec. Tamalanrea', 'Jl. Perintis Kemerdekaan, BTP Blok A-C', 'Normal'),
('GD-003', 'RPP-03', 'Gardu Rappocini', 'Kec. Rappocini', 'Jl. Hertasning, Jl. Pettarani, Jl. Landak', 'Terjadwal Padam'),
('GD-004', 'BRG-04', 'Gardu Biringkanaya', 'Kec. Biringkanaya', 'Sudiang Raya, Daya, Perumahan Bumi Permata', 'Normal');

-- 2. Data Dummy Pelanggan (6 Pelanggan dengan ID 12 Digit)
INSERT INTO tb_pelanggan (id_pelanggan, nama_pelanggan, no_telepon, alamat, password, id_gardu, push_subscription) VALUES
('538291047261', 'Andi Pratama', '081234567890', 'Jl. Pengayoman No. 12', '123456', 'GD-001', '{"endpoint":"dummy_token_andi"}'),
('538291047262', 'Rina Wijaya', '081345678901', 'Jl. Boulevard Blok F No. 4', '123456', 'GD-001', '{"endpoint":"dummy_token_rina"}'),
('538291047999', 'Siti Rahma', '085298765432', 'BTP Blok A No. 5', '123456', 'GD-002', '{"endpoint":"dummy_token_siti"}'),
('538291047888', 'Budi Santoso', '082111222333', 'Jl. Hertasning Timur No. 8', '123456', 'GD-003', NULL),
('538291047777', 'Dewi Lestari', '087844556677', 'Jl. Pettarani No. 21', '123456', 'GD-003', '{"endpoint":"dummy_token_dewi"}'),
('538291047666', 'Fajar Nugroho', '089655443322', 'Sudiang Raya No. 10', '123456', 'GD-004', '{"endpoint":"dummy_token_fajar"}');

-- 3. Data Dummy Jadwal Pemadaman (3 Skenario Status Notifikasi Berbeda)
INSERT INTO tb_jadwal_pemadaman (id_jadwal, id_gardu, tanggal_kegiatan, waktu_mulai, waktu_selesai, keterangan_jadwal, notif_h1_terkirim, notif_3jam_terkirim, notif_1jam_terkirim) VALUES
(1, 'GD-001', '2026-12-18', '09:00:00', '12:00:00', 'Pemeliharaan rutin trafo distribusi Panakkukang', 1, 0, 0),
(2, 'GD-003', '2026-12-17', '15:00:00', '17:30:00', 'Perbaikan jaringan kabel tegangan menengah', 1, 1, 0),
(3, 'GD-002', '2026-12-20', '13:00:00', '16:00:00', 'Perluasan jaringan listrik BTP Blok C', 0, 0, 0);
