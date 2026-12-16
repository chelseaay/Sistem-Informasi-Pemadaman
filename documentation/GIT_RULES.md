# Aturan Kerja Git (Branch & Commit)

## 1. Aturan Branch
Dilarang melakukan perubahan langsung di branch `main`. Gunakan jalur berikut:
* **`main`**: Kode utama yang sudah stabil dan siap dipresentasikan.
* **`development`**: Tempat menggabungkan semua fitur sebelum masuk ke `main`.
* **`feature/<nama-fitur>`**: Cabang kerja masing-masing fitur (dibuat dari `development`).
  * `feature/koneksi-mysql`
  * `feature/auth-pelanggan`
  * `feature/dashboard-pelanggan`
  * `feature/dashboard-admin`
  * `feature/web-push-notif`

## 2. Aturan Commit Message
Gunakan awalan berikut setiap kali menyimpan perubahan (`git commit`):
* `feat:` menambah fitur baru (contoh: `feat: add login page with 12 digit id`)
* `fix:` memperbaiki error/bug (contoh: `fix: repair push notification timer`)
* `docs:` menambah/mengubah dokumentasi (contoh: `docs: add database requirements`)
* `style:` merapikan tampilan/CSS (contoh: `style: update mobile card layout`)
* `chore:` mengatur folder/konfigurasi awal (contoh: `chore: setup initial folders`)
