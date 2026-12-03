# P12 - Penyelesaian atau Pengembalian Objek Transaksi dengan MVC
 
## A. Dokumentasi Persiapan Baseline P11
 
### A.1. Workspace dan Artefak P11
 
Artefak P11 telah disalin ke workspace `dpwl-2522500038\` sebagai dasar pengembangan P12. Pengembangan dilakukan secara kumulatif dengan mempertahankan struktur dan fitur dari pertemuan sebelumnya. Aplikasi dijalankan melalui Laragon (Apache dan MySQL) dengan alamat `http://localhost/dpwl-2522500038/`.
 
### A.2. Struktur Aplikasi dan Basis Data
 
Struktur aplikasi homemade MVC dan konfigurasi basis data MySQL telah diperiksa. Tabel yang digunakan dalam proses pengembalian meliputi `t_sewa`, `t_pilih`, `t_mobil`, `t_bayar`, `t_penyewa`, dan `t_kembali`. Basis data yang digunakan adalah `db_dpwl_isabella`.
 
Pemeriksaan konfigurasi dan koneksi basis data dilakukan sebelum implementasi P12 dimulai.
 
Backup basis data sebelum perubahan struktur: `db_dpwl_isabella_sebelum_p12.sql` (disimpan di luar repositori).
 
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
| 1 | Tipe kolom `stts_blk` | `enum('normal','terlambat','rusak')` | Berhasil |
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
- Status pengujian: Berhasil
- Temuan: Tidak ada kendala
- Perbaikan: -
 
### A.5. Dokumentasi dan Repositori Git
 
Dokumentasi P12 disiapkan pada `pertemuan-12\README.md`. Workspace `dpwl-2522500038\` digunakan untuk pengembangan aplikasi secara kumulatif, sedangkan hasil pekerjaan disimpan pada direktori `pertemuan-12\`.
 
Pengelolaan versi dilakukan secara bertahap menggunakan Git dengan perintah `git add .`, `git commit -m`, dan `git push`.
 
---
 
## B. Analisis Persyaratan Pengembalian Kendaraan
 
P12 mengembangkan proses pengembalian kendaraan setelah transaksi memenuhi persyaratan pembayaran, yaitu pembayaran DP dan pelunasan telah diverifikasi valid. Transaksi yang dapat diproses harus berstatus `lunas` dan belum pernah dicatat pada tahap pengembalian.
 
Proses pengembalian menggunakan tabel `t_sewa`, `t_bayar`, `t_penyewa`, `t_pilih`, `t_mobil`, dan `t_kembali`. Data pengembalian dicatat pada tingkat transaksi melalui satu record pada tabel `t_kembali`, yang mencakup waktu aktual, kondisi pengembalian, keterangan, dan referensi pembayaran pelunasan.
 
Kondisi pengembalian terdiri atas `normal`, `terlambat`, dan `rusak`. Pengembalian normal mengubah status transaksi menjadi `selesai` dan kendaraan menjadi `tersedia`. Pengembalian terlambat mempertahankan status transaksi `lunas` untuk menunggu proses denda pada P13, sedangkan kendaraan menjadi `tersedia`. Pengembalian rusak mengubah status transaksi menjadi `selesai` dan seluruh kendaraan dalam transaksi menjadi `tidaktersedia`.
 
Implementasi direncanakan menggunakan pemisahan tanggung jawab MVC. Model mengelola pengambilan, validasi, dan penyimpanan data; Controller menangani permintaan, pengendalian akses, serta alur proses; sedangkan View menyajikan informasi dan formulir pengembalian.
 
Analisis ini menjadi dasar implementasi pada Bagian C sampai dengan F. Pencatatan denda dan riwayat transaksi tidak termasuk ruang lingkup implementasi P12.
 
---
 
## C. Implementasi Model Pengembalian
 
### File yang Diimplementasikan
 
`application/models/Pengembalian_model.php`
 
Model Pengembalian bertanggung jawab untuk mengambil data transaksi yang memenuhi persyaratan pengembalian, mengambil detail transaksi, membuat kode pengembalian, memvalidasi persyaratan pengembalian, serta menyimpan data pengembalian dan memperbarui status transaksi maupun kendaraan.
 
### Method Model
 
| Method | Tanggung Jawab |
|---|---|
| `__construct()` | Menginisialisasi koneksi basis data MySQLi. |
| `getDaftarPengembalian()` | Mengambil daftar transaksi yang memenuhi persyaratan pengembalian. |
| `getDetailPengembalian()` | Mengambil detail transaksi, penyewa, pembayaran pelunasan, dan kendaraan. |
| `getDaftarKendaraan()` | Mengambil daftar kendaraan berdasarkan transaksi. |
| `buatKodePengembalian()` | Membuat kode pengembalian dengan format `RET/YYYYMMDD/NN`. |
| `prosesPengembalian()` | Memvalidasi dan memproses pengembalian, menyimpan data, serta memperbarui status transaksi dan kendaraan. |
 
### Implementasi Basis Data
 
- Pengambilan dan pengolahan data menggunakan prepared statement MySQLi.
- Relasi data transaksi, penyewa, pembayaran, dan kendaraan diambil melalui kueri lintas tabel.
- Proses penyimpanan menggunakan transaksi basis data (`begin_transaction()`, `commit()`, dan `rollback()`) untuk menjaga konsistensi perubahan data.
 
### Status Implementasi dan Pemeriksaan
 
- [x] Model Pengembalian telah diimplementasikan.
- [x] Pemeriksaan sintaks PHP telah dilakukan.
- [x] Pengujian fungsional skenario pengembalian normal.
- [x] Pemeriksaan konsistensi data pada tabel `t_kembali`, `t_sewa`, dan `t_mobil` untuk pengembalian normal.
 
**Catatan:** Pengujian fungsional dan pemeriksaan konsistensi data secara menyeluruh dilakukan pada tahap F.7 setelah seluruh komponen aplikasi terintegrasi.
 
---
 
## D. Implementasi Controller Pengembalian
 
### File yang Diimplementasikan
 
`application/controllers/Pengembalian_controller.php`
 
Controller Pengembalian bertanggung jawab menangani permintaan untuk menampilkan daftar transaksi, menampilkan detail transaksi, dan memproses pengembalian kendaraan. Controller menggunakan `Pengembalian_model` sebagai komponen pengelolaan data dan proses bisnis.
 
### Method Controller
 
| Method | Tanggung Jawab |
|---|---|
| `__construct()` | Memuat helper autentikasi dan menginisialisasi `Pengembalian_model`. |
| `index()` | Menampilkan daftar transaksi yang memenuhi persyaratan pengembalian. |
| `detail()` | Menampilkan detail transaksi berdasarkan kode sewa. |
| `proses()` | Menerima data formulir dan memanggil Model untuk memproses pengembalian. |
| `wajibMetode()` | Membatasi permintaan berdasarkan metode HTTP. |
| `redirectDenganPesan()` | Menyimpan pesan notifikasi dan menerapkan pola Post-Redirect-Get (PRG). |
 
### Pengendalian Akses dan Permintaan
 
- Akses Controller dibatasi menggunakan `require_admin_login()`.
- Halaman daftar dan detail menggunakan metode HTTP GET.
- Proses pengembalian menggunakan metode HTTP POST.
- Pesan hasil proses disimpan melalui session `flash_pengembalian`.
- Pengalihan halaman menerapkan pola Post-Redirect-Get (PRG).
- Validasi persyaratan bisnis dan pencegahan pengembalian ulang tetap dilakukan oleh Model.
 
### Status Implementasi dan Pemeriksaan
 
- [x] Controller Pengembalian telah diimplementasikan.
- [x] Kesesuaian pemanggilan method Controller dan Model telah diperiksa.
- [x] Pemeriksaan sintaks PHP telah dilakukan.
- [x] Pengujian fungsional melalui aplikasi setelah integrasi Route dan View.
 
**Catatan:** Pengujian fungsional melalui peramban dilaksanakan setelah Route dan View selesai diintegrasikan.
 
---
 
## E. Integrasi Route dan Menu Pengembalian Kendaraan
 
### File yang Diubah
 
1. `application/config/routes.php`
2. `application/views/templates/sidebar.php`
 
### Implementasi Route
 
Menambahkan tiga route untuk menghubungkan URL dengan `Pengembalian_controller`:
 
| URL | Controller dan Method |
|---|---|
| `admin/pengembalian` | `Pengembalian_controller/index` |
| `admin/pengembalian/detail/(:any)` | `Pengembalian_controller/detail/$1` |
| `admin/pengembalian/proses/(:any)` | `Pengembalian_controller/proses/$1` |
 
### Implementasi Menu
 
Menambahkan menu **Pengembalian Kendaraan** pada sidebar admin dengan tautan menuju `admin/pengembalian`. Menu ditempatkan setelah menu Serah Terima sehingga urutan menu mengikuti siklus transaksi: Verifikasi Pembayaran, Pelunasan Transaksi, Serah Terima, dan Pengembalian Kendaraan.
 
### Pemeriksaan
 
- [x] Pemetaan ketiga route telah diperiksa.
- [x] Kesesuaian nama Controller dan method telah diperiksa.
- [x] Tautan menu Pengembalian Kendaraan telah diperiksa.
- [x] Pengujian navigasi melalui browser setelah View selesai diimplementasikan.
 
**Catatan:** Pengujian navigasi dan integrasi melalui aplikasi dilakukan pada tahap F.7.
 
---
 
## F. Implementasi View Pengembalian Kendaraan
 
### File yang Diimplementasikan
 
1. `application/views/admin/pengembalian.php` untuk daftar transaksi yang siap dikembalikan.
2. `application/views/admin/pengembalian_detail.php` untuk detail transaksi, informasi pembayaran pelunasan, seluruh kendaraan, dan formulir pengembalian.
 
### F.3. Menampilkan Informasi Transaksi dan Seluruh Kendaraan
 
View detail menampilkan informasi transaksi, identitas penyewa, periode sewa, tanggal dan waktu pengambilan, serta status transaksi. Informasi tersebut diterima melalui variabel `$detail` dari Controller.
 
Seluruh kendaraan yang terkait dengan transaksi ditampilkan melalui `$daftarKendaraan`. Informasi yang disajikan meliputi nomor polisi, nama kendaraan, tarif snapshot per hari, lama sewa, dan status kendaraan.
 
Pengembalian dicatat untuk seluruh kendaraan dalam satu transaksi. Oleh karena itu, admin perlu memeriksa seluruh kendaraan sebelum menentukan kondisi pengembalian.
 
### F.4. Menampilkan Informasi Pembayaran Pelunasan
 
View detail menampilkan kode pembayaran, tanggal pembayaran, nominal pelunasan, metode pembayaran, dan status pembayaran. Informasi tersebut diterima melalui variabel `$detail` dari Controller.
 
Kode pembayaran pelunasan dikirim melalui input tersembunyi `kode_bayar` pada formulir pengembalian. Model tetap melakukan validasi untuk memastikan pembayaran berstatus valid, merupakan pembayaran milik transaksi yang diproses, dan belum pernah digunakan untuk pencatatan pengembalian.
 
### F.5. Menampilkan Formulir dan Persyaratan Pengembalian
 
View detail menyediakan formulir untuk mencatat kondisi pengembalian kendaraan. Formulir ditampilkan apabila transaksi berstatus `lunas`, kode pembayaran pelunasan tersedia, dan daftar kendaraan tidak kosong.
 
Formulir menyediakan pilihan kondisi `normal`, `terlambat`, dan `rusak`, serta kolom keterangan yang wajib diisi dengan batas maksimal 255 karakter. Data dikirim menggunakan metode HTTP POST ke route proses pengembalian berdasarkan kode transaksi.
 
Atribut `required` dan `maxlength` digunakan untuk membantu validasi masukan pada sisi peramban. Validasi akhir persyaratan pengembalian tetap dilakukan oleh Model.
 
### F.6. Menampilkan Kondisi Kendaraan dan Keterangan Pengembalian
 
Formulir pengembalian menyediakan tiga pilihan kondisi, yaitu `normal`, `terlambat`, dan `rusak`.
 
- Kondisi `normal` mengubah status transaksi menjadi `selesai` dan seluruh kendaraan menjadi `tersedia`.
- Kondisi `terlambat` mempertahankan status transaksi `lunas` sampai denda diterbitkan dan dibayar pada P13, sedangkan seluruh kendaraan menjadi `tersedia`.
- Kondisi `rusak` mengubah status transaksi menjadi `selesai` dan seluruh kendaraan dalam transaksi menjadi `tidaktersedia`.
 
Admin wajib mengisi keterangan kondisi pengembalian dengan panjang maksimal 255 karakter. Jika salah satu kendaraan dinyatakan rusak, seluruh kendaraan dalam transaksi sementara menjadi tidak tersedia. Admin dapat menyesuaikan status kendaraan yang tidak bermasalah melalui Manajemen Kendaraan.
 
### F.7. Pengujian Integrasi View, Controller, dan Model
 
Pengujian dilakukan melalui aplikasi menggunakan akun admin. Pemeriksaan basis data dilakukan melalui phpMyAdmin dengan mencocokkan data pada tabel `t_kembali`, `t_sewa`, dan `t_mobil`.
 
Pengujian dilakukan menggunakan data transaksi yang dibuat melalui alur aplikasi, yaitu transaksi `INV/20261203/01` (penyewa Isabella Nunes Fernandes, kendaraan BYD M6, periode 2026-12-03 s.d. 2026-12-04) yang telah melalui pembayaran DP dan pelunasan hingga berstatus `lunas`.
 
#### Hasil Pengujian
 
| No. | Skenario | Hasil Aktual | Status |
|---|---|---|---|
| 1 | Menampilkan daftar transaksi siap dikembalikan | Daftar memuat transaksi `lunas` dengan DP dan pelunasan `valid` yang belum tercatat pada `t_kembali`, termasuk `INV/20261203/01`. | Berhasil |
| 2 | Menampilkan detail transaksi dan seluruh kendaraan | Detail memuat identitas penyewa, periode sewa, pembayaran pelunasan `PAY/20261203/02`, kendaraan transaksi, dan formulir pengembalian. | Berhasil |
| 3 | Pengembalian normal (`INV/20261203/01`) | Record `RET/20261203/01` tersimpan pada `t_kembali` berstatus `normal` dengan kode pelunasan `PAY/20261203/02`; `t_sewa` menjadi `selesai`; kendaraan BYD M6 kembali `tersedia`; pesan keberhasilan tampil dan transaksi hilang dari daftar. | Berhasil |
| 4 | Pengembalian terlambat (`INV/20261126/02`) | Record `RET/20261203/02` tersimpan pada `t_kembali` berstatus `terlambat` dengan kode pelunasan `PAY/20261126/04`; `t_sewa` tetap `lunas` karena menunggu denda pada P13; kendaraan menjadi `tersedia`. | Berhasil |
| 5 | Pengembalian rusak (`INV/20261126/03`) | Record `RET/20261203/03` tersimpan pada `t_kembali` berstatus `rusak` dengan kode pelunasan `PAY/20261126/06`; `t_sewa` menjadi `selesai`; kendaraan menjadi `tidaktersedia`. | Berhasil |
 
#### Pemeriksaan Basis Data
 
Pemeriksaan dilakukan terhadap:
 
- `t_kembali`: pencatatan pengembalian dan referensi pembayaran.
- `t_sewa`: perubahan status transaksi.
- `t_mobil`: perubahan status seluruh kendaraan dalam transaksi.
 
Hasil pemeriksaan: Pada pengembalian normal `INV/20261203/01`: `t_kembali` memuat `RET/20261203/01` berstatus `normal` dengan `kode_bayar` `PAY/20261203/02`, `t_sewa` berstatus `selesai`, dan `t_mobil` BYD M6 berstatus `tersedia`. Data sesuai dengan hasil pada aplikasi. Pada pengembalian terlambat `INV/20261126/02`, `t_kembali` memuat `RET/20261203/02` berstatus `terlambat` dan `t_sewa` tetap `lunas`, dan kendaraan pada `t_mobil` menjadi `tersedia`. Pada pengembalian rusak `INV/20261126/03`, `t_kembali` memuat `RET/20261203/03` berstatus `rusak`, `t_sewa` menjadi `selesai`, dan kendaraan pada `t_mobil` menjadi `tidaktersedia`.
 
#### Catatan Pengujian dan Debugging
 
Tidak ada kendala pada skenario yang telah diuji.
 
**Kesimpulan Pengujian:**
Seluruh skenario yang diuji (skenario 1 sampai 5) berhasil.
 
### F.8. Ekspor Basis Data dan Penyimpanan ke Repositori Git
 
Setelah seluruh pengujian selesai, basis data `db_dpwl_isabella` diekspor menggunakan phpMyAdmin (metode Custom, format SQL) menjadi `db_dpwl_isabella.sql` pada direktori `pertemuan-12\`. Berkas ekspor memuat struktur dan data terbaru, termasuk perubahan kolom `stts_blk` pada tabel `t_kembali` yang menerima nilai `normal`, `terlambat`, dan `rusak`.
 
Seluruh berkas workspace `dpwl-2522500038\` disalin ke `pertemuan-12\`, kemudian disimpan ke repositori menggunakan `git add .`, `git commit`, dan `git push`.
 
---
 
