# P13 Denda Keterlambatan dan Riwayat Transaksi dengan MVC

Dokumentasi ini berisi laporan bertahap mengenai persiapan, analisis, implementasi arsitektur Model-View-Controller (MVC), integrasi rute serta antarmuka, hingga pengujian fitur **Denda/Biaya Keterlambatan** dan **Riwayat Transaksi Penyewa** pada mata kuliah Desain dan Pemrograman Web Lanjutan (IS203).

---

## A. Dokumentasi Persiapan Baseline P12

### A.1. Workspace dan Artefak P12
Artefak P12 telah disalin ke workspace `dpwl-2522500038\` sebagai dasar pengembangan P13. Pengembangan dilakukan secara kumulatif dengan mempertahankan struktur aplikasi dan fitur dari pertemuan sebelumnya.

### A.2. Struktur Aplikasi dan Basis Data
Struktur aplikasi *homemade MVC* dan konfigurasi basis data MySQL telah diperiksa. Tabel yang digunakan dalam proses denda dan riwayat transaksi meliputi `t_sewa`, `t_pilih`, `t_mobil`, `t_bayar`, `t_penyewa`, `t_kembali`, dan `t_denda`.

* **Status pemeriksaan:** Berhasil diverifikasi (seluruh direktori inti MVC, file konfigurasi, dan tabel basis data tersedia).
* **Temuan:** Tidak ditemukan kendala pada struktur tabel maupun kolom yang dibutuhkan.
* **Perbaikan:** Tidak diperlukan; `base_url` pada `application/config/config.php` sudah sesuai dengan nama folder workspace.

### A.3. Pemeriksaan Fitur Pengembalian P12
Fitur pengembalian kendaraan P12 diperiksa melalui aplikasi. Pemeriksaan mencakup daftar transaksi, detail pengembalian, informasi penyewa dan kendaraan, pembayaran pelunasan, pencatatan waktu aktual, kondisi pengembalian, serta pencegahan pemrosesan pengembalian berulang.

* **Status pengujian:** Berhasil dijalankan tanpa galat.
* **Temuan:** Data pengembalian tersimpan dengan baik pada `t_kembali` beserta status kondisi (`normal`, `terlambat`, `rusak`) dan waktu aktual (`tgl_wkt_blk`).
* **Perbaikan:** Tidak diperlukan perbaikan tambahan.

Data pengembalian pada tabel `t_kembali` digunakan sebagai salah satu sumber data dalam pengembangan fitur denda P13.

### A.4. Pemeriksaan Relasi Data Transaksi, Pembayaran, dan Pengembalian
Relasi data transaksi, kendaraan, penyewa, pembayaran, pengembalian, dan denda telah diperiksa berdasarkan struktur basis data aplikasi.

Relasi yang digunakan:
* `t_sewa` dengan `t_pilih` berdasarkan `kode_sewa`.
* `t_pilih` dengan `t_mobil` berdasarkan `no_plat`.
* `t_bayar` dengan transaksi berdasarkan `kode_sewa`.
* `t_kembali` dengan pembayaran berdasarkan `kode_bayar`.
* `t_denda` dengan pengembalian berdasarkan `kode_kembali`.
* `t_sewa` dengan penyewa berdasarkan `user_plg`.

* **Status pemeriksaan:** Seluruh kueri relasi antartabel berjalan konsisten dan mengembalikan data yang akurat.
* **Temuan:** Penggabungan tabel (*JOIN*) secara langsung untuk transaksi dengan banyak kendaraan dan pembayaran menghasilkan kombinasi baris berulang, sehingga kueri riwayat transaksi perlu dipisah per entitas.
* **Perbaikan:** Menerapkan pengambilan data terpisah berdasarkan `kode_sewa` pada Model Riwayat Transaksi.

---

## B. Analisis Persyaratan Denda dan Riwayat Transaksi

P13 mengembangkan fitur pencatatan denda keterlambatan dan riwayat transaksi penyewa. Denda dapat dicatat apabila transaksi berstatus `lunas`, pembayaran pelunasan berstatus `valid`, pengembalian berstatus `terlambat`, dan data pengembalian belum memiliki pencatatan denda.

Penentuan kelayakan denda mengikuti status pengembalian yang ditetapkan admin. Selisih waktu antara waktu seharusnya dan waktu aktual pengembalian digunakan sebagai informasi pendukung. Total denda dihitung berdasarkan jumlah jam keterlambatan dikalikan tarif per jam, dengan tarif awal Rp50.000.

Pengelolaan denda menggunakan tabel `t_sewa`, `t_bayar`, `t_kembali`, dan `t_denda`. Informasi kendaraan dan penyewa diperoleh melalui tabel `t_pilih`, `t_mobil`, dan `t_penyewa`. Relasi denda dengan pengembalian menggunakan `kode_kembali`.

Setelah pencatatan denda berhasil, status transaksi berubah menjadi `selesai` dan seluruh kendaraan dalam transaksi berubah menjadi `tersedia`. Penyimpanan data denda dan perubahan status dilakukan secara konsisten menggunakan transaksi basis data.

Riwayat transaksi mengambil seluruh transaksi berdasarkan `user_plg` penyewa yang sedang login. Informasi yang disajikan meliputi status transaksi, kendaraan, pembayaran, proses operasional, pengembalian, dan denda apabila tersedia.

Implementasi direncanakan menggunakan pemisahan tanggung jawab MVC. Model mengelola pengambilan, validasi, perhitungan, dan penyimpanan data; Controller menangani permintaan, pengendalian akses, serta alur proses; sedangkan View menyajikan informasi denda dan riwayat transaksi.

---

## C. Implementasi Model Denda dan Riwayat Transaksi

### C.1. Implementasi Model Denda
Model Denda diimplementasikan pada `application/models/Denda_model.php` menggunakan PHP dan MySQLi. File ini menyediakan *method* untuk:
* Mengambil daftar pengembalian terlambat yang belum memiliki denda (`getDaftarDenda()`).
* Mengambil daftar denda yang sudah tercatat (`getDaftarDendaTercatat()`).
* Mengambil detail pengembalian (`getDetailDenda()`) dan detail bukti denda (`getDetailBuktiDenda()`).
* Mengambil daftar kendaraan dalam transaksi (`getDaftarKendaraan()`).
* Membuat kode denda dengan format `FINE/YYYYMMDD/N` (`buatKodeDenda()`).
* Memproses pencatatan denda menggunakan transaksi basis data (`prosesDenda()`).

Method `prosesDenda()` memvalidasi persyaratan pengembalian dan status transaksi, mencegah pencatatan denda ganda menggunakan *named lock* (`GET_LOCK`), menyimpan data ke tabel `t_denda`, serta memperbarui status transaksi menjadi `selesai` dan status kendaraan menjadi `tersedia`. Penyimpanan denda dan perubahan status dilakukan dalam satu transaksi basis data (`begin_transaction` & `commit`). Apabila proses mengalami kegagalan, perubahan dibatalkan melalui mekanisme `rollback`.

### C.2. Implementasi Model Riwayat Transaksi
Model Riwayat Transaksi diimplementasikan pada `application/models/Transaksi_model.php` melalui penambahan method `getRiwayatTransaksi()` menggunakan PHP dan MySQLi.

Method ini digunakan untuk mengambil seluruh riwayat transaksi berdasarkan identitas penyewa (`user_plg`), meliputi:
* Data utama transaksi dari tabel `t_sewa`.
* Rincian kendaraan dari tabel `t_pilih` dan `t_mobil`.
* Riwayat pembayaran dari tabel `t_bayar`.
* Data pengembalian dari tabel `t_kembali` yang dihubungkan melalui `kode_bayar`.
* Data denda dari tabel `t_denda` yang ditelusuri melalui relasi pengembalian dan pembayaran.

Pengambilan data dilakukan menggunakan *prepared statement* secara terpisah per kelompok data agar tidak menggandakan baris transaksi akibat relasi *one-to-many*. Total denda dihitung berdasarkan perkalian `telat_jam` dengan `tarif_per_jam` tanpa menambahkan kolom total denda pada tabel `t_denda`. Data riwayat diurutkan berdasarkan tanggal mulai transaksi secara menurun sehingga transaksi terbaru ditampilkan lebih dahulu.

---

## D. Implementasi Controller Denda dan Riwayat Transaksi

### D.1. Membuat Controller Denda
Controller Denda dibuat pada `application/controllers/Denda_controller.php` untuk menangani proses pengelolaan denda oleh admin. Controller ini menyediakan *method* untuk:
* `index()` menampilkan daftar pengembalian terlambat yang belum memiliki denda dan daftar denda yang telah tercatat.
* `detail()` menampilkan detail pengembalian terlambat beserta kendaraan dalam transaksi.
* `cetak()` menampilkan bukti denda yang telah dicatat.
* `proses()` menerima jumlah jam keterlambatan dan tarif per jam, kemudian meneruskan pencatatan kepada Model.

Controller membatasi akses menggunakan `require_admin_login()` dan memeriksa metode HTTP melalui `wajibMetode()`. Permintaan untuk menampilkan halaman menggunakan `GET`, sedangkan pemrosesan denda menggunakan `POST`. Setelah proses berhasil atau gagal, pesan hasil disimpan dalam *session* dan pengguna diarahkan melalui `redirectDenganPesan()` menggunakan pola *Post-Redirect-Get* (PRG).

### D.2. Memodifikasi Controller Penyewa untuk Menampilkan Riwayat Transaksi
Berkas `application/controllers/Mpenyewa_controller.php` dimodifikasi dengan menambahkan method `riwayatTransaksi()`. Method ini menangani permintaan halaman riwayat transaksi penyewa yang sedang login.

Proses yang diterapkan meliputi:
1. Memeriksa *session* `penyewa_user_plg` untuk memastikan penyewa telah login.
2. Membatasi akses halaman menggunakan metode HTTP `GET`.
3. Mengambil identitas penyewa dari *session*.
4. Memanggil `getRiwayatTransaksi()` pada `Transaksi_model` untuk memperoleh data transaksi milik penyewa.
5. Mengirimkan data riwayat transaksi dan jumlah kendaraan pada keranjang aktif ke view `penyewa/riwayat_transaksi`.
6. Menangani kesalahan pengambilan data menggunakan pencatatan error (`error_log`) dan respons HTTP 500.

**Verifikasi:**
* Method `riwayatTransaksi()` berada di dalam class `Mpenyewa_controller`.
* Pemanggilan `getRiwayatTransaksi()` sesuai dengan method pada `Transaksi_model`.
* View `penyewa/riwayat_transaksi` tersedia.
* Route `penyewa/riwayat-transaksi` mengarah ke `Mpenyewa_controller/riwayatTransaksi`.

---

## E. Integrasi Route dan Navigasi Menu

### E.1. Menambahkan Route Denda dan Riwayat Transaksi
Berkas `application/config/routes.php` dimodifikasi dengan menambahkan lima *route* P13 tanpa menghapus *route* dari pertemuan sebelumnya.

| URL | Controller / Method | Tujuan |
| :--- | :--- | :--- |
| `admin/denda` | `Denda_controller/index` | Daftar denda |
| `admin/denda/detail/(:any)` | `Denda_controller/detail/$1` | Detail denda |
| `admin/denda/proses/(:any)` | `Denda_controller/proses/$1` | Proses pencatatan denda |
| `admin/denda/cetak/(:any)` | `Denda_controller/cetak/$1` | Pencetakan bukti denda |
| `penyewa/riwayat-transaksi` | `Mpenyewa_controller/riwayatTransaksi` | Riwayat transaksi penyewa |

**Verifikasi:**
* Route P2–P12 tetap dipertahankan tanpa duplikasi pemetaan URL.
* Seluruh route P13 mengarah ke Controller dan method yang sesuai.

### E.2. Mengintegrasikan Menu Denda pada Sidebar Admin
Berkas `application/views/templates/sidebar.php` dimodifikasi dengan menambahkan menu **Denda Keterlambatan** pada navigasi admin setelah menu **Pengembalian Kendaraan** yang diarahkan ke URL `admin/denda` menggunakan ikon `fa-money`.

**Verifikasi:**
* Menu Denda Keterlambatan tampil pada sidebar admin dan mengarah ke `admin/denda`.
* Menu-menu dari pertemuan sebelumnya tetap tersedia.

### E.3. Mengintegrasikan Navigasi Riwayat pada Navbar Penyewa
Berkas `application/views/katalog/navbar.php` dimodifikasi dengan menambahkan menu **Riwayat** pada navigasi penyewa (di dalam blok kondisi `$isPenyewaLogin`) yang diarahkan ke URL `penyewa/riwayat-transaksi`.

**Verifikasi:**
* Menu Riwayat hanya tampil ketika penyewa sudah login dan mengarah ke halaman `penyewa/riwayat-transaksi`.

---

## F. Implementasi View Denda dan Riwayat Transaksi

### F.1. Membuat View Daftar Denda (`denda.php`)
Berkas `application/views/admin/denda.php` dibuat menggunakan template AdminLTE untuk menampilkan dua tabel terpisah: pengembalian terlambat yang belum didenda dan pengembalian terlambat yang dendanya sudah tercatat.

**Verifikasi:**
* Kondisi daftar kosong ditangani dengan pesan informatif.
* Tautan **Detail / Proses** dan **Cetak Bukti Denda** mengarah ke *route* yang sesuai dengan pengodean karakter `/` menjadi `~`.
* Seluruh keluaran data diamankan menggunakan `htmlspecialchars()`.

### F.2. Membuat View Detail dan Proses Denda (`denda_detail.php`)
Berkas `application/views/admin/denda_detail.php` dibuat untuk menampilkan informasi lengkap transaksi, penyewa, pembayaran pelunasan, pengembalian kendaraan, daftar kendaraan, serta formulir pencatatan denda (`telat_jam` dan `tarif_per_jam`).

**Verifikasi:**
* Sistem menghitung durasi keterlambatan dan menampilkan rekomendasi jumlah jam (pembulatan ke atas), namun keputusan akhir tetap dapat disesuaikan oleh admin.
* Estimasi total denda diperbarui secara *real-time* menggunakan JavaScript saat input diubah.
* Formulir mengirimkan data melalui metode `POST` dengan dialog konfirmasi sebelum disimpan.

### F.3. Membuat View Cetak Bukti Denda (`denda_cetak.php`)
Berkas `application/views/admin/denda_cetak.php` dibuat untuk menampilkan dokumen bukti pencatatan denda yang siap cetak.

**Verifikasi:**
* Memuat kode denda, kode pengembalian, kode transaksi, identitas penyewa, rincian kendaraan, perhitungan denda, dan informasi pelunasan.
* Tata letak cetak diatur menggunakan CSS `@media print` dengan ukuran kertas A4 orientasi potret (`portrait`) serta menyembunyikan elemen navigasi AdminLTE saat dicetak.

### F.4. Membuat View Riwayat Transaksi Penyewa (`riwayat_transaksi.php`)
Berkas `application/views/penyewa/riwayat_transaksi.php` dibuat menggunakan template penyewa (`katalog/header.php`, `navbar.php`, `footer.php`) untuk menampilkan seluruh transaksi milik penyewa yang sedang login.

**Verifikasi:**
* Menampilkan status transaksi dengan *badge* warna yang sesuai untuk 8 status (`keranjang`, `diajukan`, `disetujui`, `aktif`, `lunas`, `selesai`, `ditolak`, `batal`).
* Rincian pembayaran, pengembalian, dan denda ditampilkan menggunakan komponen Bootstrap *Collapse*.
* Informasi internal admin (`ket_blk`) tidak ditampilkan pada halaman penyewa.

---

## G. Pengujian dan Artefak Basis Data

### G.1. Skenario Pengujian
* **Skenario Valid:** Pencatatan denda pada pengembalian berstatus `terlambat` berhasil menyimpan data ke `t_denda` dengan format `FINE/YYYYMMDD/N`, mengubah `status_sewa` menjadi `selesai`, dan memperbarui `status_unit` kendaraan menjadi `tersedia`. Riwayat transaksi muncul pada akun penyewa terkait.
* **Skenario Tidak Valid & Kasus Batas:** Percobaan mencatat denda ulang pada pengembalian yang sudah didenda ditolak oleh sistem. Pengembalian lebih awal tetap dapat diproses dengan nilai jam `0` atau sesuai kebijakan admin. Akses halaman tanpa login atau metode HTTP yang salah ditolak dengan kode respons yang sesuai (405/redirect).

Pengujian skenario di atas dijalankan pada salinan basis data.

Skenario valid juga dijalankan melalui aplikasi: pengembalian `RET/20261203/02` (`INV/20261126/02`) dicatat sebagai `FINE/20261213/1` dengan 4 jam × Rp50.000 = Rp200.000, status transaksi menjadi `selesai`, dan kendaraan `BN 1663 PJ` `tersedia`.

### G.2. Ekspor Basis Data
Struktur dan data terbaru setelah seluruh implementasi P13 selesai telah diekspor ke dalam berkas `.sql` di dalam direktori `pertemuan-13\`.