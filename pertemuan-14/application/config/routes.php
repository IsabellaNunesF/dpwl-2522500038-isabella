
<?php
// DIPERBARUI - application/config/routes.php

$route = [];

// Route P2/P3 - dipertahankan
$route['default_controller'] = 'home';
$route['info/(:any)']        = 'home/info/$1';
$route['login']              = 'auth/login';
$route['auth/login']         = 'auth/login';
$route['auth/logout']        = 'auth/logout';
$route['admin']              = 'admin/index';

// P4: BARU - semua proses CRUD admin dipindahkan di bawah /admin/madmin
$route['admin/madmin']               = 'madmin_controller/index';
$route['admin/madmin/tambah']        = 'madmin_controller/tambah';
$route['admin/madmin/ubah/(:any)']   = 'madmin_controller/ubah/$1';
$route['admin/madmin/hapus/(:any)']  = 'madmin_controller/hapus/$1';

// Route P5
// dari href(menu), diproses ke Mobil_controller dengan mengerjakan method index() yang memanggil sadmin/mobil_view
$route['admin/mobil'] = 'Mobil_controller/index';
$route['admin/mobil/tambah'] = 'Mobil_controller/tambah';
$route['admin/mobil/ubah/(:any)'] = 'Mobil_controller/ubah/$1';
$route['admin/mobil/hapus/(:any)'] = 'Mobil_controller/hapus/$1';

// Route P6
$route['katalog'] = 'Katalog_controller/index';
$route['katalog/detail/(:any)'] = 'Katalog_controller/detail/$1';
$route['auth/register'] = 'Auth/register';
$route['auth/login-penyewa'] = 'Auth/loginPenyewa';
$route['auth/logout-penyewa'] = 'Auth/logoutPenyewa';
$route['penyewa/profil'] = 'Mpenyewa_controller/profil';
$route['default_controller'] = 'Katalog_controller';

// Route P7 - Transaksi dan Keranjang
$route['transaksi/tambah'] = 'Transaksi_controller/tambah';
$route['transaksi/keranjang'] = 'Transaksi_controller/keranjang';
$route['transaksi/perbarui-periode'] = 'Transaksi_controller/perbaruiPeriode';
$route['transaksi/hapus'] = 'Transaksi_controller/hapus';
$route['transaksi/hapus/(:any)'] = 'Transaksi_controller/hapus/$1';
$route['transaksi/checkout'] = 'Transaksi_controller/checkout';

// Route P8 - Menambahkan Manajemen Data Penyewa pada sisi Admin
$route['admin/mpenyewa'] = 'Mpenyewa_controller/index';
$route['admin/mpenyewa/tambah'] = 'Mpenyewa_controller/tambah';
$route['admin/mpenyewa/ubah/(:any)'] = 'Mpenyewa_controller/ubah/$1';
$route['admin/mpenyewa/hapus/(:any)'] = 'Mpenyewa_controller/hapus/$1';
// Foto KTP/SIM dilayani lewat controller (hanya admin atau pemilik foto)
$route['penyewa/foto/(:any)/(:any)'] = 'Mpenyewa_controller/foto/$1/$2';

// Route P9 - Pembayaran Awal (DP) dan Verifikasi Pembayaran
$route['transaksi/saya'] = 'Transaksi_controller/saya';
$route['transaksi/pembayaran'] = 'Transaksi_controller/pembayaran';
$route['transaksi/unggah-bukti'] = 'Transaksi_controller/unggahBukti';
// Bukti transfer dilayani lewat controller (hanya admin atau pemilik), ?kode_bayar=
$route['transaksi/bukti'] = 'Transaksi_controller/bukti';
$route['admin/pembayaran'] = 'Pembayaran_controller/index';
$route['admin/pembayaran/detail'] = 'Pembayaran_controller/detail';
$route['admin/pembayaran/verifikasi'] = 'Pembayaran_controller/verifikasi';

// Route P10 - Pelunasan dan Dokumen Transaksi (hanya admin)
$route['admin/pembayaran/pelunasan'] = 'Pembayaran_controller/pelunasanIndex';
$route['admin/pembayaran/pelunasan/proses/(:any)'] = 'Pembayaran_controller/prosesPelunasan/$1';
$route['admin/pembayaran/dokumen/(:any)'] = 'Pembayaran_controller/dokumenTransaksi/$1';
$route['admin/pembayaran/pelunasan/(:any)'] = 'Pembayaran_controller/pelunasanDetail/$1';

// Route P11 - Pemenuhan dan Serah Terima Kendaraan 
$route['admin/serah-terima'] = 'SerahTerima_controller/index';
$route['admin/serah-terima/detail/(:any)'] = 'SerahTerima_controller/detail/$1';
$route['admin/serah-terima/proses/(:any)'] = 'SerahTerima_controller/proses/$1';

// Route P12 - Penyelesaian dan Pengembalian Kendaraan
$route['admin/pengembalian'] = 'Pengembalian_controller/index';
$route['admin/pengembalian/detail/(:any)'] = 'Pengembalian_controller/detail/$1';
$route['admin/pengembalian/proses/(:any)'] = 'Pengembalian_controller/proses/$1';

// Route P13 - Denda/Biaya Keterlambatan
$route['admin/denda'] = 'Denda_controller/index';
$route['admin/denda/detail/(:any)'] = 'Denda_controller/detail/$1';
$route['admin/denda/proses/(:any)'] = 'Denda_controller/proses/$1';
$route['admin/denda/cetak/(:any)'] = 'Denda_controller/cetak/$1';
$route['penyewa/riwayat-transaksi'] = 'Mpenyewa_controller/riwayatTransaksi';


// Route P14 - Dasbor dan Laporan Transaksi
// Dasbor menggunakan $route['admin'] = 'Admin/index';
$route['admin/laporan/sewa'] = 'Laporan_controller/sewa';
