# P14 - Dasbor Analitik dan Laporan Transaksi Berbasis MVC

## A. Validasi Baseline P13

| Komponen                    | Hasil Pemeriksaan | Status |
| --------------------------- | ----------------- | ------ |
| Sumber artefak P13          | Isi `pertemuan-13\` identik dengan workspace `DPWL-2522500038\` (dibandingkan per berkas, hanya `README.md` yang berbeda) dan telah disalin ke `pertemuan-14\`. | Sesuai |
| Workspace dan konfigurasi   | `base_url` pada `application/config/config.php` adalah `http://localhost/dpwl-2522500038/`, sesuai nama folder workspace. Apache dan MySQL aktif di Laragon. | Sesuai |
| Struktur aplikasi dan MVC   | `index.php`, `system/`, `application/config`, `controllers`, `models`, `views`, `helpers`, dan templat AdminLTE 2.4.18 tersedia. Controller P13 (`Denda_controller`, `Pengembalian_controller`, dll.) dan `auth_helper.php` ada. | Sesuai |
| Koneksi basis data          | `application/config/database.php` memakai MySQLi ke `db_dpwl_isabella`. Halaman `login` memberi HTTP 200 dan `admin` tanpa sesi dialihkan (302) ke `auth/login`. | Sesuai |
| Tabel dan relasi basis data | Tabel `t_sewa`, `t_pilih`, `t_mobil`, `t_penyewa`, `t_bayar`, `t_kembali`, `t_denda` tersedia dengan kolom yang dibutuhkan (`sttus_byr`, `tgl_wkt_byr`, `tgl_wkt_blk`, `status_sewa`, `telat_jam`, `tarif_per_jam`). Relasi dipakai lewat kolom kunci, tanpa constraint foreign key di basis data. | Sesuai |
| Fitur P1-P13                | Kode autentikasi, kendaraan, katalog, transaksi, pembayaran, serah terima, pengembalian, denda, dan riwayat penyewa tidak diubah dari artefak P13. | Sesuai |

**Temuan dan perbaikan:**

- Tidak ada foreign key yang didefinisikan; integritas relasi dijaga oleh aplikasi sehingga kueri P14 memakai kolom kunci yang sama dengan P13.
- Data aktual: `t_sewa` 3 baris (semua `selesai`, `tgl_mulai` 2026-11-26 s.d. 2026-12-03), `t_pilih` 4, `t_bayar` 8 (semua `valid`, total Rp1.650.000), `t_kembali` 8, `t_denda` 5. Angka ini dipakai sebagai pembanding hasil dasbor.

**Status Baseline P13:** Siap Digunakan

**Catatan:** Pemeriksaan dilakukan lewat perbandingan berkas, kueri langsung ke basis data, dan permintaan HTTP ke aplikasi. Pengujian tampilan penuh per fitur P1-P13 dilakukan ulang sebagai regresi pada tahap F.3.
