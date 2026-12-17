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

---

## B. Analisis Kebutuhan Dasbor Analitik dan Laporan Transaksi

### B.1. Kebutuhan Dasbor

Dasbor menyajikan enam indikator utama:

1. Total transaksi penyewaan.
2. Total kendaraan yang disewa.
3. Total pembayaran terverifikasi.
4. Total nominal pembayaran terverifikasi.
5. Total transaksi selesai.
6. Total denda tercatat.

Visualisasi menggunakan **Doughnut Chart** untuk menampilkan jumlah transaksi berdasarkan status.

### B.2. Kebutuhan Pengolahan Data

Pengolahan data menggunakan tabel transaksi, penyewa, kendaraan, pembayaran, pengembalian, dan denda sesuai relasi basis data aplikasi.

Dasar periode disesuaikan dengan jenis informasi:

- Transaksi dan kendaraan: `t_sewa.tgl_mulai`.
- Transaksi selesai dan denda: `t_kembali.tgl_wkt_blk`.
- Pembayaran: `t_bayar.tgl_wkt_byr`.

Pengolahan menggunakan JOIN, prepared statement, dan fungsi agregasi dengan memperhatikan kemungkinan penggandaan hasil akibat relasi antartabel.

### B.3. Kebutuhan Laporan

Laporan menyajikan informasi transaksi, penyewa, kendaraan, status transaksi, pembayaran, dan denda sesuai ketersediaan data.

Penyaringan dilakukan berdasarkan periode yang dipilih. Hasil rincian dan rekapitulasi harus konsisten dengan data sumber.

### B.4. Pembagian Tanggung Jawab MVC

- **Model:** mengambil dan mengolah data dasbor serta laporan.
- **Controller:** mengendalikan akses, memvalidasi parameter, dan menyiapkan data untuk View.
- **View:** menyajikan indikator, grafik donat, filter periode, dan laporan transaksi.

### B.5. Catatan Analisis

- Temuan atau keputusan khusus: satu transaksi dapat memiliki beberapa kendaraan (`t_pilih`) dan beberapa pembayaran (`t_bayar`), sehingga agregasi kendaraan, pembayaran, dan denda pada laporan dipisah dalam subquery per transaksi. Indikator total denda berarti jumlah pencatatan denda; nominal denda per transaksi dihitung terpisah pada laporan dari `telat_jam * tarif_per_jam`.
- Hal yang perlu diperhatikan saat implementasi: pembayaran memakai batas akhir eksklusif (`tgl_wkt_byr < tanggal_selesai + 1 hari`) karena kolomnya bertipe `datetime`; Chart.js dimuat dari aset lokal AdminLTE; seluruh parameter periode divalidasi di Controller dan dikirim ke Model lewat prepared statement. Pada basis data belum ada foreign key, sehingga relasi mengikuti kolom kunci yang dipakai P13.

**Status Analisis:** Selesai

---

## C. Implementasi Model Dasbor Analitik dan Laporan Transaksi

### C.1. Implementasi Model Dasbor

Model Dasbor diimplementasikan pada `application/models/Dasbor_model.php` menggunakan PHP dan MySQLi prepared statement.

Model ini menyediakan method untuk:

- `getRingkasan()` mengambil enam indikator dasbor berdasarkan periode dan kriteria pada kueri.
- `getTransaksiPerStatus()` menghitung transaksi berdasarkan status penyewaan.
- `getTransaksiPerPeriode()` mengelompokkan transaksi berdasarkan bulan tanggal mulai sewa.
- `getPembayaranPerPeriode()` mengelompokkan pembayaran valid berdasarkan bulan waktu pembayaran.
- `getLaporanTransaksi()` mengambil laporan transaksi beserta jumlah kendaraan, total pembayaran valid, dan total denda.

Method `ambilSatuBaris()` dan `ambilSemuaBaris()` digunakan untuk menjalankan prepared statement dan mengembalikan hasil kueri dalam bentuk array.

Pengolahan data menggunakan subquery dan fungsi agregasi. Pada laporan transaksi, agregasi kendaraan, pembayaran, dan denda dilakukan secara terpisah agar relasi one-to-many tidak menggandakan nilai agregat per transaksi.

Periode transaksi, kendaraan, transaksi selesai, dan denda mengikuti `t_sewa.tgl_mulai`. Periode pembayaran mengikuti `t_bayar.tgl_wkt_byr` dengan status pembayaran `valid`.

**Pemeriksaan Model** (dijalankan langsung terhadap `db_dpwl_isabella`, periode 2026-11-01 s.d. 2026-12-31):

- `getRingkasan()`: transaksi 3, kendaraan 3, pembayaran valid 8, nominal Rp1.650.000, transaksi selesai 3, denda 1.
- `getTransaksiPerStatus()`: `selesai` = 3.
- `getLaporanTransaksi()`: 3 baris, satu baris per transaksi; total pembayaran valid 450.000, 450.000, 300.000 dan total denda 0, 0, 200.000.
- Periode tanpa transaksi (2020-01-01 s.d. 2020-01-31): seluruh indikator bernilai 0.

**Catatan temuan:**

- Basis data berisi sisa data uji lama tanpa induk di `t_sewa` (2 baris `t_bayar`, 1 baris `t_pilih`, dan 4 dari 5 baris `t_denda` tidak tersambung ke transaksi). Akibatnya indikator pembayaran (dihitung dari `t_bayar` saja, sesuai modul) bernilai 8 sedangkan total pembayaran pada laporan per transaksi lebih kecil, dan indikator denda (dihubungkan ke `t_sewa`) bernilai 1 dari 5 baris `t_denda`. Data tidak diubah karena struktur dan data basis data tidak boleh diubah tanpa kebutuhan yang ditetapkan.
- Pada Model, indikator transaksi selesai dan denda mengikuti `t_sewa.tgl_mulai` sesuai kode modul, sedangkan analisis B.2 menyebut `t_kembali.tgl_wkt_blk`. Implementasi mengikuti kode Model.

---

## D. Implementasi Controller Dasbor dan Laporan

### D.1. Pengembangan Controller Admin

Controller Dasbor dikembangkan pada `application/controllers/Admin.php` dengan mengintegrasikan `Dasbor_model.php`.

Pengembangan meliputi:

- Penerapan autentikasi admin melalui `require_admin_login()`.
- Penentuan periode bawaan dari awal bulan sampai tanggal hari ini.
- Pengambilan parameter `tanggal_mulai` dan `tanggal_selesai`.
- Validasi format dan validitas tanggal serta urutan periode.
- Pemanggilan method Model untuk mengambil ringkasan indikator, transaksi berdasarkan status dan periode, serta pembayaran berdasarkan periode.
- Pengiriman data dan pesan kesalahan ke View `admin/index`.
- Pembatasan metode permintaan menggunakan method `wajibMetode()`.

Validasi tanggal dilakukan melalui method `validasiTanggal()` dengan format `YYYY-MM-DD` dan zona waktu `Asia/Jakarta`.

Nama pengguna yang dikirim ke View kini berasal dari `$_SESSION['admin_username']` (sebelumnya teks tetap), sama seperti controller admin lain pada P13.

### D.2. Implementasi Controller Laporan Transaksi

Controller Laporan dibuat pada `application/controllers/Laporan_controller.php` untuk menangani halaman laporan transaksi.

Implementasi meliputi:

- Integrasi dengan `Dasbor_model.php`.
- Penerapan autentikasi admin melalui `require_admin_login()`.
- Pembatasan permintaan menggunakan metode HTTP `GET`.
- Penentuan periode bawaan dari awal bulan sampai tanggal hari ini.
- Pengambilan dan validasi parameter `tanggal_mulai` dan `tanggal_selesai`.
- Pemanggilan method `getLaporanTransaksi()` untuk mengambil data laporan.
- Penghitungan rekapitulasi pembayaran dan denda dari baris laporan yang sama.
- Pengiriman data laporan, filter, rekapitulasi, dan pesan kesalahan ke View `admin/laporan_sewa`.
- Penanganan kesalahan pengambilan data dari Model.

Validasi periode memastikan tanggal menggunakan format `YYYY-MM-DD`, merupakan tanggal kalender yang valid, dan tanggal mulai tidak melebihi tanggal selesai.

---

## E. Integrasi Route dan Navigasi Dasbor serta Laporan

### E.1. Penambahan Route Laporan Transaksi

Route laporan transaksi ditambahkan pada `application/config/routes.php` dengan pemetaan:

- URL: `admin/laporan/sewa`
- Controller: `Laporan_controller`
- Method: `sewa()`

Route tersebut digunakan untuk mengakses halaman laporan transaksi melalui Controller Laporan. Route yang telah tersedia dari P1-P13 tetap dipertahankan.

### E.2. Penambahan Menu Laporan Transaksi

Navigasi admin dikembangkan pada `application/views/templates/sidebar.php`.

Perubahan meliputi:

- Mengubah label Dashboard menjadi Dasbor Analitik.
- Menambahkan menu Laporan dengan submenu Laporan Sewa.
- Menghubungkan submenu dengan route `admin/laporan/sewa`.
- Menampilkan penanda aktif pada menu sesuai route yang sedang dibuka.
- Mempertahankan menu administrasi yang telah tersedia pada P1-P13.

Navigasi menggunakan struktur menu AdminLTE 2.4.18 dan URL yang dibentuk melalui `site_url()`. Tombol Logout (form POST ke `auth/logout`) ditambahkan di akhir menu sesuai modul.

### E.3. Pemeriksaan Route dan Navigasi

Pemeriksaan dilakukan untuk memastikan route laporan telah diarahkan ke Controller yang sesuai dan navigasi P14 telah terintegrasi dengan struktur menu aplikasi.

| No. | Aspek Pemeriksaan | Hasil Aktual | Status |
| --- | ----------------- | ------------ | ------ |
| 1 | Pemetaan route laporan | `routes.php` memuat `admin/laporan/sewa` -> `Laporan_controller/sewa`; berkas lolos `php -l`. | Sesuai |
| 2 | Pemanggilan method `sewa()` | Permintaan `admin/laporan/sewa` dengan sesi admin mencapai `sewa()` dan menghasilkan pesan `View tidak ditemukan: ...views/admin/laporan_sewa.php`, yang dapat diterima pada tahap ini karena View dibuat di tahap F.2. | Sesuai |
| 3 | Tautan menu Laporan | Submenu Laporan Sewa memakai `site_url('admin/laporan/sewa')`. | Sesuai |
| 4 | Tautan menu Dasbor Analitik | Menu memakai `site_url('admin')`; halaman `admin` dengan sesi admin tampil dengan sidebar baru. | Sesuai |
| 5 | Keberlanjutan route dan menu P1-P13 | Seluruh route P1-P13 pada `routes.php` tidak diubah (hanya penambahan di akhir berkas); seluruh item menu P1-P13 masih ada di `sidebar.php`. | Sesuai |
| 6 | Pengendalian akses admin | Permintaan `admin/laporan/sewa` tanpa sesi admin dialihkan ke `auth/login` oleh `require_admin_login()`. | Sesuai |

**Catatan temuan dan perbaikan:**

- Pengujian dilakukan melalui PHP CLI dengan sesi admin simulasi dan permintaan HTTP ke aplikasi. Pengujian klik menu di peramban dilakukan pada tahap F.3.
- Tidak ada perbaikan diperlukan.

**Status Pemeriksaan E.3:** Sesuai

---

## F. Implementasi View Dasbor Analitik dan Laporan Sewa

### F.1. Pengembangan View Dasbor Admin

View dasbor admin dikembangkan pada `application/views/admin/index.php`.

Hasil implementasi meliputi:

1. Enam indikator utama dasbor.
2. Filter periode berdasarkan tanggal mulai dan tanggal selesai.
3. Informasi periode yang dipilih.
4. Satu grafik Doughnut berdasarkan status transaksi.
5. Keterangan status dan jumlah transaksi.
6. Integrasi Chart.js menggunakan aset lokal AdminLTE 2.4.18.
7. Penanganan kondisi data kosong.

**Catatan temuan dan perbaikan:**

- Keluaran HTML diperiksa lewat PHP CLI: periode 2026-11-01 s.d. 2026-12-31 menampilkan 3, 3, 8, Rp 1.650.000, 3, 1 dan memuat pemanggilan `Doughnut`; periode 2020-01 menampilkan seluruh indikator 0 dan teks "Tidak ada data transaksi pada periode ini."; tanggal mulai melebihi tanggal selesai menampilkan pesan galat. Tampilan visual grafik di peramban diperiksa pada F.3.

**Status Implementasi:** Selesai

### F.2. Pengembangan View Laporan Transaksi

View laporan transaksi dibuat pada `application/views/admin/laporan_sewa.php`.

Hasil implementasi meliputi:

1. Filter laporan berdasarkan tanggal mulai dan tanggal selesai.
2. Informasi periode laporan.
3. Rekapitulasi total pembayaran valid dan total denda.
4. Tabel rincian transaksi dan identitas penyewa.
5. Informasi periode sewa, kendaraan, dan status transaksi.
6. Total pembayaran valid dan total denda per transaksi.
7. Penanganan kondisi laporan tanpa data.

**Catatan temuan dan perbaikan:**

- Keluaran HTML diperiksa lewat PHP CLI: periode 2026-11-01 s.d. 2026-12-31 menampilkan 3 transaksi, total pembayaran Rp 1.200.000 dan total denda Rp 200.000 (sama dengan jumlah baris tabel dari Model); periode 2020-01 menampilkan "Tidak terdapat transaksi sewa pada periode yang dipilih."
- Total pembayaran laporan (Rp1.200.000) lebih kecil dari nominal pembayaran dasbor (Rp1.650.000) karena dasbor menghitung semua `t_bayar` valid menurut `tgl_wkt_byr`, sedangkan laporan hanya pembayaran dari transaksi pada periode; selisih Rp450.000 berasal dari 2 baris `t_bayar` sisa data uji yang tidak punya induk di `t_sewa`.

**Status Implementasi:** Selesai

### F.3. Pengujian View Dasbor dan Laporan Sewa

| No. | Skenario | Hasil Aktual | Status |
| --- | -------- | ------------ | ------ |
| 1 | Menampilkan dasbor analitik | Halaman `admin` dengan sesi admin tampil dengan enam kartu indikator dan sidebar baru. | Sesuai |
| 2 | Filter periode dasbor | Periode 2026-11-01 s.d. 2026-12-31: 3, 3, 8, Rp 1.650.000, 3, 1 (cocok dengan kueri langsung ke basis data). Periode 2020-01: semua 0. Tanggal terbalik: pesan galat. | Sesuai |
| 3 | Menampilkan grafik transaksi berdasarkan status | HTML memuat canvas, keterangan status `selesai` = 3, total 3, dan pemanggilan `Doughnut` dengan Chart.js lokal. Periode kosong menampilkan "Tidak ada data transaksi pada periode ini." Render visual di peramban tidak diuji dalam sesi ini. | Sesuai (render visual belum diperiksa) |
| 4 | Menampilkan halaman Laporan Sewa | `admin/laporan/sewa` tampil, menu Laporan > Laporan Sewa tersedia di sidebar. | Sesuai |
| 5 | Filter periode laporan | Periode 2026-11-01 s.d. 2026-12-31 menampilkan 3 transaksi; periode 2020-01 menampilkan "Tidak terdapat transaksi sewa pada periode yang dipilih." | Sesuai |
| 6 | Menampilkan ringkasan pembayaran dan denda | Total pembayaran Rp 1.200.000 dan total denda Rp 200.000, sama dengan jumlah baris laporan dari Model. | Sesuai |
| 7 | Menampilkan tabel laporan transaksi | Kolom kode sewa, penyewa, tanggal, waktu ambil, jumlah kendaraan, status, pembayaran valid, dan denda tampil untuk 3 transaksi. | Sesuai |
| 8 | Pengujian regresi menu dan fitur P1-P13 | Halaman admin madmin, mobil, mpenyewa, pembayaran, pelunasan, serah-terima, pengembalian, dan denda tampil tanpa galat PHP. Katalog menampilkan satu peringatan `htmlspecialchars(): Charset` pada CLI; berkas view katalog identik dengan P13 sehingga bukan dampak P14. | Sesuai |

Catatan pengujian:

- Tanggal pengujian: 2026-12-17.
- Data uji: `db_dpwl_isabella` apa adanya (3 transaksi `selesai`, 8 pembayaran valid, 5 pencatatan denda).
- Temuan: pengujian dijalankan lewat PHP CLI dengan sesi admin simulasi, bukan klik di peramban; alur login, aksi POST (verifikasi, pengembalian, denda), dan sisi penyewa tidak dijalankan ulang. Selisih angka dasbor dan laporan berasal dari sisa data uji tanpa induk (lihat C.1 dan F.2).
- Perbaikan: tidak ada.

---

## Ekspor Basis Data

Basis data `db_dpwl_isabella` diekspor dengan `mysqldump` setelah seluruh implementasi P14 selesai dan disimpan sebagai `pertemuan-14/db_dpwl_isabella.sql` (struktur dan data terbaru). P14 tidak mengubah struktur maupun data basis data, sehingga isi ekspor sama dengan ekspor P13 (selain penanda waktu ekspor).
