# P12 - Penyelesaian atau Pengembalian Objek Transaksi dengan MVC

## A. Dokumentasi Persiapan Baseline P11

### A.1. Workspace dan Artefak P11

Artefak P11 telah disalin ke workspace `dpwl-2522500038\` sebagai dasar pengembangan P12. Pengembangan dilakukan secara kumulatif dengan mempertahankan struktur dan fitur dari pertemuan sebelumnya. Aplikasi dijalankan melalui Laragon (Apache dan MySQL) dengan alamat `http://localhost/dpwl-2522500038/`.

### A.2. Struktur Aplikasi dan Basis Data

Struktur aplikasi homemade MVC dan konfigurasi basis data MySQL telah diperiksa. Tabel yang digunakan dalam proses pengembalian meliputi `t_sewa`, `t_pilih`, `t_mobil`, `t_bayar`, `t_penyewa`, dan `t_kembali`. Basis data yang digunakan adalah `db_dpwl_isabella`.

Pemeriksaan konfigurasi dan koneksi basis data dilakukan sebelum implementasi P12 dimulai.


#### Penyesuaian Struktur Kolom `stts_blk`

Pada basis data hasil P11, kolom `t_kembali.stts_blk` bertipe `ENUM('normal','terlambat')` sehingga belum dapat menyimpan kondisi pengembalian `rusak`. Kolom disesuaikan dengan perintah berikut (dijalankan satu kali):

```sql
ALTER TABLE t_kembali
MODIFY COLUMN stts_blk
ENUM('normal', 'terlambat', 'rusak')
COLLATE utf8mb4_unicode_520_ci
NOT NULL DEFAULT 'normal';
```

Perintah tersebut hanya mengubah definisi kolom `stts_blk`. Tidak ada tabel atau kolom baru dan data lama pada `t_kembali` tidak berubah.

Pemeriksaan pada tab Structure tabel `t_kembali`:

| No | Pemeriksaan | Hasil Aktual | Status |
|---|---|---|---|
| 1 | Tipe kolom `stts_blk` | `enum('normal','terlambat','rusak')` |  Berhasil |
| 2 | Atribut kolom `stts_blk` | Null = No, Default = `normal`, collation `utf8mb4_unicode_520_ci` | Berhasil |
| 3 | Kolom lain dan data lama `t_kembali` | Tidak berubah | Berhasil |

### A.3. Pemeriksaan Fitur Serah Terima P11

Fitur serah terima kendaraan P11 diperiksa melalui aplikasi. Pemeriksaan mencakup daftar transaksi, detail transaksi, informasi penyewa dan kendaraan, proses konfirmasi, pencatatan waktu aktual pengambilan, perubahan status, serta pencegahan pemrosesan ulang.

Hasil pemeriksaan:
- Status pengujian: Berhasil
- Temuan: Tidak ada kendala
- Perbaikan: -

### A.4. Pemeriksaan Fitur Pembayaran dan Pelunasan

Fitur pembayaran DP, verifikasi pembayaran, dan pelunasan diperiksa melalui aplikasi. Pemeriksaan mencakup nominal pembayaran, jenis pembayaran, status verifikasi, keterkaitan pembayaran dengan transaksi, perubahan status transaksi, serta penyajian informasi pembayaran.

Hasil pemeriksaan:
- Status pengujian: Berhasil/Gagal
- Temuan: Tidak ada kendala
- Perbaikan: -
### A.5. Dokumentasi dan Repositori Git

Dokumentasi P12 disiapkan pada `pertemuan-12\README.md`. Workspace `dpwl-2522500038\` digunakan untuk pengembangan aplikasi secara kumulatif, sedangkan hasil pekerjaan disimpan pada direktori `pertemuan-12\`.

Pengelolaan versi dilakukan secara bertahap menggunakan Git dengan perintah `git add .`, `git commit -m`, dan `git push`.

---
