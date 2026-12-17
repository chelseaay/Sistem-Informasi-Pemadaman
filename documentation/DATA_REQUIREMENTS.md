# Daftar Kebutuhan Data
**Proyek:** Sistem Informasi dan Notifikasi Pemadaman Listrik Berbasis Web  
**Tech Stack:** PHP Native, MySQL, Bootstrap, HTML/CSS/JavaScript (XAMPP)  
**Repository:** `https://github.com/chelseaay/Sistem-Informasi-Pemadaman`

---

## 1. Struktur & Hubungan Antar-Tabel
Sistem menggunakan database MySQL (`db_pemadaman_listrik`) yang terdiri dari **3 tabel utama** yang saling terhubung:
* `tb_gardu` menjadi **tabel induk** untuk wilayah aliran listrik.
* `tb_pelanggan` terhubung ke `tb_gardu` melalui `id_gardu` (**Foreign Key**) agar sistem mengetahui pelanggan mana yang terdampak.
* `tb_jadwal_pemadaman` terhubung ke `tb_gardu` melalui `id_gardu` (**Foreign Key**) untuk menentukan wilayah yang dijadwalkan padam.

---

## 2. Rincian Kebutuhan Data

### A. Data Pelanggan (`tb_pelanggan`)
Menyimpan data akun pelanggan untuk login menggunakan 12 digit ID Pelanggan PLN serta menyimpan token izin *Web Push Notification* browser.

| Nama Field | Tipe Data (MySQL) | Status Kunci | Keterangan / Fungsi |
| :--- | :--- | :--- | :--- |
| `id_pelanggan` | `VARCHAR(12)` | **Primary Key** | Nomor meteran / ID Pelanggan PLN (12 digit) untuk login. |
| `nama_pelanggan` | `VARCHAR(100)` | - | Nama lengkap pelanggan untuk tampilan dashboard. |
| `no_telepon` | `VARCHAR(15)` | - | Nomor HP aktif pelanggan. |
| `alamat` | `TEXT` | - | Alamat lengkap rumah pelanggan. |
| `password` | `VARCHAR(255)` | - | Kata sandi akun pelanggan (disarankan di-*hash*). |
| `id_gardu` | `VARCHAR(10)` | **Foreign Key** | Penghubung ke tabel `tb_gardu` (wilayah aliran listrik pelanggan). |
| `push_subscription` | `TEXT` | - | Token izin notifikasi browser HP/laptop untuk pengiriman Web Push. |

### B. Data Gardu (`tb_gardu`)
Menyimpan data gardu distribusi beserta cakupan area dan status kondisi listrik saat ini.

| Nama Field | Tipe Data (MySQL) | Status Kunci | Keterangan / Fungsi |
| :--- | :--- | :--- | :--- |
| `id_gardu` | `VARCHAR(10)` | **Primary Key** | Kode unik gardu pada sistem (contoh: `GD-001`). |
| `kode_gardu` | `VARCHAR(20)` | - | Kode teknis gardu di lapangan (contoh: `PNK-01`). |
| `nama_gardu` | `VARCHAR(100)` | - | Nama wilayah gardu agar mudah dibaca pengguna. |
| `lokasi_gardu` | `VARCHAR(150)` | - | Kecamatan atau kelurahan lokasi gardu berada. |
| `cakupan_area` | `TEXT` | - | Daftar nama jalan atau kompleks yang dialiri gardu ini. |
| `status_gardu` | `ENUM('Normal','Terjadwal Padam','Gangguan')` | - | Penanda status kondisi aliran listrik gardu saat ini. |

### C. Data Jadwal Pemadaman (`tb_jadwal_pemadaman`)
Menyimpan jadwal pemadaman terencana dan penanda (*flag*) pengiriman notifikasi bertahap agar pengingat tidak terkirim berulang-ulang.

| Nama Field | Tipe Data (MySQL) | Status Kunci | Keterangan / Fungsi |
| :--- | :--- | :--- | :--- |
| `id_jadwal` | `INT AUTO_INCREMENT` | **Primary Key** | Nomor urut otomatis setiap jadwal pemadaman. |
| `id_gardu` | `VARCHAR(10)` | **Foreign Key** | Penghubung ke `tb_gardu` yang akan mengalami pemadaman. |
| `tanggal_kegiatan` | `DATE` | - | Tanggal dilaksanakannya pemadaman (`YYYY-MM-DD`). |
| `waktu_mulai` | `TIME` | - | Jam mulai listrik padam (`HH:MM:SS`). |
| `waktu_selesai` | `TIME` | - | Estimasi jam listrik menyala kembali. |
| `keterangan_jadwal` | `TEXT` | - | Penyebab atau deskripsi kegiatan (misal: pemeliharaan trafo). |
| `notif_h1_terkirim` | `TINYINT(1)` | - | Penanda notifikasi **H-1 Hari** (`0` = belum, `1` = sudah). |
| `notif_3jam_terkirim` | `TINYINT(1)` | - | Penanda notifikasi **H-3 Jam** (`0` = belum, `1` = sudah). |
| `notif_1jam_terkirim` | `TINYINT(1)` | - | Penanda notifikasi **H-1 Jam** (`0` = belum, `1` = sudah). |

---

## 3. Contoh Data Simulasi (Dummy Data)

### Contoh `tb_gardu`
| id_gardu | kode_gardu | nama_gardu | lokasi_gardu | cakupan_area | status_gardu |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `GD-001` | `PNK-01` | Gardu Panakkukang | Kec. Panakkukang | Jl. Pengayoman, Jl. Boulevard | Terjadwal Padam |
| `GD-002` | `TMN-02` | Gardu Tamalanrea | Kec. Tamalanrea | Perintis Kemerdekaan, BTP Blok A | Normal |

### Contoh `tb_pelanggan`
| id_pelanggan | nama_pelanggan | no_telepon | alamat | id_gardu | push_subscription |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `538291047261` | Andi Pratama | `081234567890` | Jl. Pengayoman No. 12 | `GD-001` | *(token_browser_andi)* |
| `538291047999` | Siti Rahma | `085298765432` | BTP Blok A No. 5 | `GD-002` | *(token_browser_siti)* |

### Contoh `tb_jadwal_pemadaman`
| id_jadwal | id_gardu | tanggal_kegiatan | waktu_mulai | waktu_selesai | keterangan_jadwal | notif_h1_terkirim | notif_3jam_terkirim | notif_1jam_terkirim |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `1` | `GD-001` | `2026-12-20` | `09:00:00` | `12:00:00` | Pemeliharaan rutin trafo distribusi | `1` | `0` | `0` |




Data Pelanggan (tb_pelanggan)

id_pelanggan (VARCHAR 12, Primary Key) — Nomor meteran PLN untuk login.
nama_pelanggan (VARCHAR 100) — Nama lengkap pelanggan.
no_telepon (VARCHAR 15) — Nomor HP aktif pelanggan.
alamat (TEXT) — Alamat rumah pelanggan.
password (VARCHAR 255) — Kata sandi akun.
id_gardu (VARCHAR 10, Foreign Key) — Penghubung pelanggan ke wilayah gardu listriknya.
push_subscription (TEXT) — Token izin browser HP/laptop untuk menerima Web Push Notification.
Data Gardu (tb_gardu)
id_gardu (VARCHAR 10, Primary Key) — Kode unik gardu di sistem (contoh: GD-001).
kode_gardu (VARCHAR 20) — Kode teknis gardu lapangan.
nama_gardu (VARCHAR 100) — Nama wilayah gardu.
lokasi_gardu (VARCHAR 150) — Kecamatan/kelurahan lokasi gardu.
cakupan_area (TEXT) — Daftar jalan/perumahan yang dialiri gardu tersebut.
status_gardu (ENUM) — Status listrik (Normal, Terjadwal Padam, Gangguan).
Data Jadwal Pemadaman (tb_jadwal_pemadaman)
id_jadwal (INT Auto Increment, Primary Key) — Nomor urut jadwal.
id_gardu (VARCHAR 10, Foreign Key) — Gardu yang mengalami pemadaman.
tanggal_kegiatan (DATE) — Tanggal pemadaman berlangsung.
waktu_mulai (TIME) — Jam mulai listrik padam.
waktu_selesai (TIME) — Estimasi jam listrik menyala kembali.
keterangan_jadwal (TEXT) — Penyebab/alasan pemadaman.
notif_h1_terkirim (TINYINT) — Penanda notifikasi H-1 hari sudah terkirim (0 = belum, 1 = sudah).
notif_3jam_terkirim (TINYINT) — Penanda notifikasi H-3 jam sudah terkirim (0 = belum, 1 = sudah).
notif_1jam_terkirim (TINYINT) — Penanda notifikasi H-1 jam sudah terkirim (0 = belum, 1 = sudah).
