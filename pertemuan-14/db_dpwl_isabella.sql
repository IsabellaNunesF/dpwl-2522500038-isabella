-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: db_dpwl_isabella
-- ------------------------------------------------------
-- Server version	8.0.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `t_admin`
--

DROP TABLE IF EXISTS `t_admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_admin` (
  `username` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `password` char(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `status_akun` enum('aktif','nonaktif') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'nonaktif',
  PRIMARY KEY (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_admin`
--

LOCK TABLES `t_admin` WRITE;
/*!40000 ALTER TABLE `t_admin` DISABLE KEYS */;
INSERT INTO `t_admin` VALUES ('Isabella','$2a$12$xVE8Pkjid1ftyc2b42nZ7O57rA4YRwgMV5Wez1JfoAo4yuys0lBmC','aktif');
/*!40000 ALTER TABLE `t_admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_bayar`
--

DROP TABLE IF EXISTS `t_bayar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_bayar` (
  `kode_bayar` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `tgl_wkt_byr` datetime NOT NULL,
  `ft_byr` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `mtode_byr` enum('tunai','transfer') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `jns_byr` enum('dp','pelunasan') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `nominal` mediumint NOT NULL,
  `sttus_byr` enum('pending','valid','invalid') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `tgl_wkt_ver` datetime DEFAULT NULL,
  `kode_sewa` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  PRIMARY KEY (`kode_bayar`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_bayar`
--

LOCK TABLES `t_bayar` WRITE;
/*!40000 ALTER TABLE `t_bayar` DISABLE KEYS */;
INSERT INTO `t_bayar` VALUES ('PAY/20261126/01','2026-11-26 14:02:54','ft_byr_20261126070254_2cfc1667ef07f3c3.jpg','transfer','dp',135000,'valid','2026-11-26 14:03:11','INV/20261126/01'),('PAY/20261126/02','2026-11-26 14:30:50',NULL,'tunai','pelunasan',315000,'valid','2026-11-26 14:30:50','INV/20261126/01'),('PAY/20261126/03','2026-11-26 14:56:43','ft_byr_20261126075643_1503308715ecca63.png','transfer','dp',90000,'valid','2026-11-26 14:57:12','INV/20261126/02'),('PAY/20261126/04','2026-11-26 14:57:35','ft_byr_20261126075735_7cea7bc4ad852145.png','transfer','pelunasan',210000,'valid','2026-11-26 14:57:35','INV/20261126/02'),('PAY/20261126/05','2026-11-26 15:02:04','ft_byr_20261126080204_6208f3a4aa167c3a.png','transfer','dp',135000,'valid','2026-11-26 15:02:10','INV/20261126/03'),('PAY/20261126/06','2026-11-26 15:02:44',NULL,'tunai','pelunasan',315000,'valid','2026-11-26 15:02:44','INV/20261126/03'),('PAY/20261203/01','2026-12-03 14:17:40','ft_byr_20261203071740_7b6d6d247eda59a7.jpg','transfer','dp',135000,'valid','2026-12-03 14:17:50','INV/20261203/01'),('PAY/20261203/02','2026-12-03 14:18:14',NULL,'tunai','pelunasan',315000,'valid','2026-12-03 14:18:14','INV/20261203/01');
/*!40000 ALTER TABLE `t_bayar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_denda`
--

DROP TABLE IF EXISTS `t_denda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_denda` (
  `kode_denda` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `telat_jam` tinyint(1) NOT NULL,
  `tarif_per_jam` mediumint NOT NULL,
  `kode_kembali` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  PRIMARY KEY (`kode_denda`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_denda`
--

LOCK TABLES `t_denda` WRITE;
/*!40000 ALTER TABLE `t_denda` DISABLE KEYS */;
INSERT INTO `t_denda` VALUES ('FINE/20260703/1',1,50000,'RET/20260703/01'),('FINE/20260703/2',3,50000,'RET/20260703/02'),('FINE/20260703/3',2,25000,'RET/20260702/01'),('FINE/20260704/1',3,0,'RET/20260704/01'),('FINE/20261213/1',4,50000,'RET/20261203/02');
/*!40000 ALTER TABLE `t_denda` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_kembali`
--

DROP TABLE IF EXISTS `t_kembali`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_kembali` (
  `kode_kembali` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `tgl_wkt_blk` datetime NOT NULL,
  `stts_blk` enum('normal','terlambat','rusak') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'normal',
  `ket_blk` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `kode_bayar` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  PRIMARY KEY (`kode_kembali`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_kembali`
--

LOCK TABLES `t_kembali` WRITE;
/*!40000 ALTER TABLE `t_kembali` DISABLE KEYS */;
INSERT INTO `t_kembali` VALUES ('RET/20260702/01','2026-07-02 21:30:00','terlambat','rese','PAY/20260702/03'),('RET/20260703/01','2026-07-03 15:47:00','terlambat','mobil sedikit kotor','PAY/20260703/01'),('RET/20260703/02','2026-07-03 23:11:00','terlambat','telat 3 jam','PAY/20260703/02'),('RET/20260704/01','2026-07-04 09:46:00','terlambat','bensin tidak diisi full','PAY/20260704/02'),('RET/20260706/01','2026-07-06 14:10:00','normal','','PAY/20260706/01'),('RET/20261203/01','2026-12-03 14:18:53','normal','gut','PAY/20261203/02'),('RET/20261203/02','2026-12-03 14:28:08','terlambat','telat','PAY/20261126/04'),('RET/20261203/03','2026-12-03 14:32:14','rusak','rusek','PAY/20261126/06');
/*!40000 ALTER TABLE `t_kembali` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_mobil`
--

DROP TABLE IF EXISTS `t_mobil`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_mobil` (
  `no_plat` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `nm_mobil` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `nkursi` tinyint(1) NOT NULL,
  `nbagasi` tinyint(1) NOT NULL,
  `jns_mobil` enum('SUV','MPV','City Car') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `transmisi` enum('AT','MT') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `thn_buat` year NOT NULL,
  `ft_depan` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `ft_blkg` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `ft_interior` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `hrg_hari` mediumint NOT NULL,
  `cttn_unit` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `status_unit` enum('tersedia','disewa','tidaktersedia') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'tersedia',
  PRIMARY KEY (`no_plat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_mobil`
--

LOCK TABLES `t_mobil` WRITE;
/*!40000 ALTER TABLE `t_mobil` DISABLE KEYS */;
INSERT INTO `t_mobil` VALUES ('B 4 LIP','Toyota Kijang Innova Reborn 2.4 V Diesel',7,2,'MPV','AT',2020,'ft_depan_20261022061516_f049b640fb2fc047.jpg','','',650000,'Toyota Kijang Innova Reborn 2.4 V Diesel tahun 2020 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin diesel 2.4 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1020 AC','Honda Brio 1.2 RS CVT',5,2,'City Car','AT',2021,'ft_depan_20261022061718_87d150f1bd1ef4ba.jpg','','',370000,'Honda Brio 1.2 RS CVT tahun 2021 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi otomatis CVT dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 1058 AN','Toyota Kijang Innova Reborn 2.0 G',7,2,'MPV','AT',2020,'ft_depan_20261022063956_c6f4b8e302a6935b.jpg','','',550000,'Toyota Kijang Innova Reborn 2.0 G tahun 2020 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin bensin 2.0 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1060 LZQ','Toyota Kijang Innova Reborn 2.4 G Diesel',7,2,'MPV','AT',2025,'ft_depan_20261022064034_18297bbe2140f33b.jpg','','',700000,'Toyota Kijang Innova Reborn 2.4 G Diesel tahun 2025 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin diesel 2.4 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1070 VKT','Toyota Kijang Innova Reborn 2.4 G Diesel',7,2,'MPV','AT',2025,'ft_depan_20261022064046_82c57ecca6dff097.jpg','','',700000,'Toyota Kijang Innova Reborn 2.4 G Diesel tahun 2025 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin diesel 2.4 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1078 AU','Toyota Kijang Innova Reborn 2.4 G Diesel',7,2,'MPV','AT',2023,'ft_depan_20261022064059_26c02aa319cedf23.jpg','','',680000,'Toyota Kijang Innova Reborn 2.4 G Diesel tahun 2023 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin diesel 2.4 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1142 PJ','Toyota Kijang Innova Reborn 2.0 V',7,2,'MPV','AT',2021,'ft_depan_20261022064114_2a7c2a19573b77d0.jpg','','',600000,'Toyota Kijang Innova Reborn 2.0 V tahun 2021 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin bensin 2.0 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1169 TE','Honda Brio 1.2 RS CVT',5,2,'City Car','AT',2025,'ft_depan_20261022064144_44da8b391b9ae07c.jpg','','',450000,'Honda Brio 1.2 RS CVT tahun 2025 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi otomatis CVT dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 1194 AB','Honda BR-V 1.5 CVT (All New Honda BR-V)',7,2,'SUV','AT',2022,'ft_depan_20261022064226_fb3b8257fca96bde.jpg','ft_blkg_20261022064226_3681ef70f32268bc.jpg','ft_interior_1782637173_6a40e275ce5f4.jpg',500000,'Honda BR-V 1.5 CVT tahun 2022 merupakan kendaraan kategori SUV Crossover berkapasitas 7 penumpang yang dilengkapi transmisi otomatis CVT dan mesin bensin 1.5 liter. Kendaraan ini menawarkan kabin yang luas, posisi berkendara yang nyaman, serta ground clearance yang tinggi sehingga cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1362 QG','Toyota Kijang Innova Reborn 2.0 V',7,2,'MPV','AT',2022,'ft_depan_20261022064241_ce0d740dce944c40.jpg','','',620000,'Toyota Kijang Innova Reborn 2.0 V tahun 2022 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin bensin 2.0 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1460 AD','Honda Brio 1.2 Satya E CVT',5,2,'City Car','AT',2023,'ft_depan_1782633878_6a40d596adbe7.jpeg','ft_blkg_1782636359_6a40df470f445.jpeg','ft_interior_1782636359_6a40df470f762.jpg',380000,'Honda Brio 1.2 Satya E CVT tahun 2023 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi otomatis CVT dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 1467 AV','Toyota Kijang Innova Reborn 2.0 G',7,2,'MPV','AT',2020,'','','',550000,'Toyota Kijang Innova Reborn 2.0 G tahun 2020 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin bensin 2.0 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1470 AA','Toyota Kijang Innova Reborn 2.0 G',7,2,'MPV','AT',2022,'','','',580000,'Toyota Kijang Innova Reborn 2.0 G tahun 2022 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin bensin 2.0 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1570 AC','Honda Brio 1.2 RS CVT',5,2,'City Car','AT',2024,'','','',420000,'Honda Brio 1.2 RS CVT tahun 2024 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi otomatis CVT dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 1611 XX','BYD M6',6,1,'SUV','AT',2025,'ft_depan_20261015074927_0e48b36ebc1459a9.jpg',NULL,NULL,450000,'Mobil Elektrik','tidaktersedia'),('BN 1639 AA','Honda Brio 1.2 Satya E CVT',5,2,'City Car','AT',2020,'','','',350000,'Honda Brio 1.2 Satya E CVT tahun 2020 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi otomatis CVT dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 1663 PJ','Honda Brio 1.2 E MT',5,2,'City Car','MT',2020,'','','',300000,'Honda Brio 1.2 E MT tahun 2020 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi manual dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 1721 PI','Toyota Kijang Innova Reborn 2.0 G',7,2,'MPV','AT',2020,'','','',550000,'Toyota Kijang Innova Reborn 2.0 G tahun 2020 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin bensin 2.0 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1744 NZM','Toyota Kijang Innova Reborn 2.4 V Diesel',7,2,'MPV','AT',2025,'','','',750000,'Toyota Kijang Innova Reborn 2.4 V Diesel tahun 2025 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin diesel 2.4 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1752 AA','Honda Brio 1.2 E CVT',5,2,'City Car','AT',2020,'','','',360000,'Honda Brio 1.2 E CVT tahun 2020 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi otomatis CVT dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 1755 AA','Honda Brio 1.2 Satya S CVT',5,2,'City Car','AT',2020,'','','',340000,'Honda Brio 1.2 Satya S CVT tahun 2020 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi otomatis CVT dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 1759 PJ','Toyota Kijang Innova 2.0 V',7,2,'MPV','AT',2021,'ft_depan_1782315293_6a3bf91d7762c.jpg','ft_blkg_1782315293_6a3bf91d77c96.jpg','ft_interior_1782315293_6a3bf91d77ff4.jpg',600000,'Toyota Kijang Innova 2.0 V A/T TGN tahun 2021 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin bensin 2.0 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1760 QF','Toyota Kijang Innova Reborn 2.0 V',7,2,'MPV','AT',2025,'','','',650000,'Toyota Kijang Innova Reborn 2.0 V tahun 2025 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin bensin 2.0 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1798 AB','Honda Brio 1.2 RS MT',5,2,'City Car','MT',2023,'','','',350000,'Honda Brio 1.2 RS MT tahun 2023 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi manual dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 1847 PJ','Toyota Avanza Facelift',7,2,'MPV','AT',2021,'ft_depan_1782637461_6a40e39544772.jpeg','ft_blkg_1782637461_6a40e39544aa2.jpg','ft_interior_1782637461_6a40e39544d76.jpg',500000,'Toyota Avanza Facelift merupakan kendaraan kategori MPV dengan kapasitas 7 penumpang yang dirancang untuk memberikan kenyamanan dan efisiensi dalam berbagai kebutuhan perjalanan. Kendaraan ini memiliki kabin yang luas, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1888 XY','Honda Brio 1.2 E MT',5,2,'City Car','MT',2022,'','','',330000,'Honda Brio 1.2 E MT tahun 2022 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi manual dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 1895 PI','Toyota Kijang Innova Reborn 2.0 V',7,2,'MPV','AT',2020,'','','',580000,'Toyota Kijang Innova Reborn 2.0 V tahun 2020 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin bensin 2.0 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 1911 AB','Honda Brio Satya 1.2 E CVT CKD',5,2,'City Car','AT',2023,'ft_depan_1782316518_6a3bfde609bdf.jpg','ft_blkg_1782316518_6a3bfde60a610.jpg','ft_interior_1782316518_6a3bfde60aaeb.jpg',400000,'Honda Brio Satya 1.2 E CVT CKD tahun 2023 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi otomatis CVT dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 1926 AP','Honda Brio 1.2 RS CVT',5,2,'City Car','AT',2022,'','','',380000,'Honda Brio 1.2 RS CVT tahun 2022 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi otomatis CVT dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 1999 ZZ','Honda Brio 1.2 RS CVT',5,2,'City Car','AT',2024,'','','',420000,'Honda Brio 1.2 RS CVT tahun 2024 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi otomatis CVT dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 2000 AA','Toyota Kijang Innova Reborn 2.0 V',7,2,'MPV','AT',2022,'','','',620000,'Toyota Kijang Innova Reborn 2.0 V tahun 2022 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin bensin 2.0 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 2111 BB','Toyota Kijang Innova Reborn 2.4 V Diesel',7,2,'MPV','AT',2023,'','','',720000,'Toyota Kijang Innova Reborn 2.4 V Diesel tahun 2023 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin diesel 2.4 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 2222 CC','Honda Brio 1.2 Satya S MT',5,2,'City Car','MT',2021,'','','',310000,'Honda Brio 1.2 Satya S MT tahun 2021 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi manual dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 2285 BRH','Toyota Kijang Innova Reborn 2.4 V Diesel',7,2,'MPV','AT',2026,'','','',800000,'Toyota Kijang Innova Reborn 2.4 V Diesel tahun 2026 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin diesel 2.4 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 2333 DD','Honda Brio 1.2 Satya E CVT',5,2,'City Car','AT',2025,'','','',400000,'Honda Brio 1.2 Satya E CVT tahun 2025 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi otomatis CVT dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 2444 EE','Toyota Kijang Innova Reborn 2.0 G',7,2,'MPV','AT',2024,'','','',600000,'Toyota Kijang Innova Reborn 2.0 G tahun 2024 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin bensin 2.0 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 2555 FF','Honda Brio 1.2 RS CVT',5,2,'City Car','AT',2022,'','','',380000,'Honda Brio 1.2 RS CVT tahun 2022 merupakan kendaraan kategori City Car dengan kapasitas 5 penumpang yang dilengkapi transmisi otomatis CVT dan mesin bensin 1.2 liter. Kendaraan ini memiliki desain kompak, konsumsi bahan bakar yang efisien, serta cocok digunakan untuk kebutuhan transportasi harian maupun perjalanan dalam kota.','tersedia'),('BN 2625 SQQ','Toyota Kijang Innova Reborn 2.4 V Diesel',7,2,'MPV','AT',2025,'','','',750000,'Toyota Kijang Innova Reborn 2.4 V Diesel tahun 2025 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin diesel 2.4 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 2666 GG','Toyota Kijang Innova Reborn 2.4 G Diesel',7,2,'MPV','AT',2021,'','','',600000,'Toyota Kijang Innova Reborn 2.4 G Diesel tahun 2021 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin diesel 2.4 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 2736 PKU','Toyota Kijang Innova Reborn 2.4 V Diesel',7,2,'MPV','AT',2025,'','','',750000,'Toyota Kijang Innova Reborn 2.4 V Diesel tahun 2025 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin diesel 2.4 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia'),('BN 2786 VQT','Toyota Kijang Innova Reborn 2.4 V Diesel',7,2,'MPV','AT',2026,'','','',800000,'Toyota Kijang Innova Reborn 2.4 V Diesel tahun 2026 merupakan kendaraan kategori MPV berkapasitas 7 penumpang yang dilengkapi transmisi otomatis dan mesin diesel 2.4 liter. Kendaraan ini menawarkan kabin yang luas, kenyamanan berkendara yang baik, serta cocok digunakan untuk perjalanan keluarga, wisata, maupun perjalanan dinas.','tersedia');
/*!40000 ALTER TABLE `t_mobil` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_penyewa`
--

DROP TABLE IF EXISTS `t_penyewa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_penyewa` (
  `user_plg` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `sandi` char(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `nik` char(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `nm_lngkp` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `no_hp` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `almt_lngkp` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `ft_ktp` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `ft_sim_a` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  PRIMARY KEY (`user_plg`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_penyewa`
--

LOCK TABLES `t_penyewa` WRITE;
/*!40000 ALTER TABLE `t_penyewa` DISABLE KEYS */;
INSERT INTO `t_penyewa` VALUES ('aisyah','$2a$12$LVZV/4iq2tnFwZo0j16dpumm8jfCNmAWDbizIk6ltSa4j1uEGLeyS','1971922019928288','Aisyah Nurul Putri','087766761234','Jl. Raden Said Abdullah Kota Sungailiat','ft_ktp_20261126071007_4566a412ce5b63f1.jpg','ft_sim_a_20261126071007_5d4e51934f575825.jpg'),('andi','$2y$10$abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLM2','1971030303030003','Andi Prasetyo','082156789012','Jl. Merdeka RT 003 RW 003 Kel. Bukit Intan Kec. Bukit Intan Kota Pangkalpinang Provinsi Kepulauan Bangka Belitung',NULL,NULL),('bella','$2y$10$xTMKEQbr6CR95EusEKHk5uc/MxpsXHBVf0B2uvGB2rmY.9IMJaNRK','1273936251920357','Isabella Nunes Fernandes','08283719372','jalanjalan',NULL,NULL),('budi','$2y$10$abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLMN','1971010101010001','Budi Santoso','081234567890','Jl. Depati Hamzah RT 001 RW 001 Kel. Air Itam Kec. Bukit Intan Kota Pangkalpinang Provinsi Kepulauan Bangka Belitung',NULL,NULL),('dewi','$2y$10$abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLM3','1971040404040004','Dewi Lestari','082267890123','Jl. Ahmad Yani RT 004 RW 004 Kel. Gabek Kec. Gabek Kota Pangkalpinang Provinsi Kepulauan Bangka Belitung',NULL,NULL),('eko','$2y$10$abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLM4','1971050505050005','Eko Widodo','085378901234','Jl. Sudirman RT 005 RW 005 Kel. Girimaya Kec. Girimaya Kota Pangkalpinang Provinsi Kepulauan Bangka Belitung',NULL,NULL),('gema','$2y$10$yLYgFo9VhVu0L/g2pvvO5ujSpT0tO2dt28URyVD5MAVz8LYe2R9gq','1971041210910012','Gema Saputra','08126672888','Jl. Sriwijaya RT 004 RW 002 Kel. Asam Kec. Rangkui Kota Pangkalpinang Provinsi Kepulauan Bangka Belitung','ft_ktp_1782316776_6a3bfee8711f0.jpg','ft_sim_a_1782316776_6a3bfee871739.jpg'),('irhamdani','$2y$10$zc96yRwpTlsfvig7zA9nReftZAn1NFIi7o.WymyAfhIv1I8rVErc.','1971012009940001','Irhamdani','081378772655','Jl. Depati Hamzah RT 009 RW 003 Kel. Air Itam Kec. Bukit Intan Kota Pangkalpinang Provinsi Kepulauan Bangka Belitung','ft_ktp_1782632700_6a40d0fc4ee6c.webp',NULL),('Isabella','$2y$10$2fCBE61wLn/SQq8DnUckEud8thNRVAiwQPCj3B8aaXZ7ORCgA1iw.','2379635180786528','Isabella Nunes Fernandes','08283719372','Dul','ft_ktp_20261112083310_ba165c03e9df0584.jpg','ft_sim_a_20261112083310_1c43f85140ed1b38.jpg'),('Isabellanf','$2y$10$eyGRzTic0ayDefnfJNagGO9O8GY5iFu969C.au1N.muU9GIzR2832','1234567890228855','Isabella Nunes Fernandes','0812936383','jalan jalan',NULL,NULL),('Isabellanf25','$2y$10$8HcedKBMGM0PpTIJzKPKJ.QF5FVn2YzPnyonU0vYMgVr1rkw9ih82','1122334455667788','Isabella Nunes Fernandes','098679386294','jalanjalan',NULL,'ft_sim_a_20261105082056_fafc0e4dfa3b1a2e.jpg'),('joko','$2y$10$abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLM8','1971090909090009','Joko Susilo','085812345678','Jl. Veteran RT 009 RW 009 Kel. Pasar Padi Kec. Taman Sari Kota Pangkalpinang Provinsi Kepulauan Bangka Belitung',NULL,NULL),('lintang','$2y$10$abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLM9','1971101010100010','Lintang Pradipta','085923456789','Jl. Bangka RT 010 RW 010 Kel. Selindung Kec. Gerunggang Kota Pangkalpinang Provinsi Kepulauan Bangka Belitung',NULL,NULL),('maya','$2y$10$abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLM7','1971080808080008','Maya Sari','085701234567','Jl. Imam Bonjol RT 008 RW 008 Kel. Opas Indah Kec. Gerunggang Kota Pangkalpinang Provinsi Kepulauan Bangka Belitung',NULL,NULL),('ratna','$2y$10$NfvB6cLtk4ho9zvHGRw2VOQHiCvyhThcmzMkdgVUiTOU6qNO1b4du','1012929292929292','Ratna Dewi','08191919','Jl. Belinyu Bangka',NULL,NULL),('rini','$2y$10$abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLM5','1971060606060006','Rini Wulandari','085489012345','Jl. Pahlawan RT 006 RW 006 Kel. Kampung Melayu Kec. Rangkui Kota Pangkalpinang Provinsi Kepulauan Bangka Belitung',NULL,NULL),('siti','$2y$10$abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLM1','1971020202020002','Siti Aminah','081345678901','Jl. Sriwijaya RT 002 RW 002 Kel. Asam Kec. Rangkui Kota Pangkalpinang Provinsi Kepulauan Bangka Belitung',NULL,NULL),('tono','$2y$10$abcdefghijklmnopqrstuvwxyz0123456789ABCDEFGHIJKLM6','1971070707070007','Tono Supriyadi','085690123456','Jl. Diponegoro RT 007 RW 007 Kel. Ketapang Kec. Rangkui Kota Pangkalpinang Provinsi Kepulauan Bangka Belitung',NULL,NULL);
/*!40000 ALTER TABLE `t_penyewa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_pilih`
--

DROP TABLE IF EXISTS `t_pilih`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_pilih` (
  `kode_sewa` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `no_plat` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `hrg_sewa` mediumint NOT NULL,
  `n_hari` tinyint(1) NOT NULL,
  PRIMARY KEY (`kode_sewa`,`no_plat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_pilih`
--

LOCK TABLES `t_pilih` WRITE;
/*!40000 ALTER TABLE `t_pilih` DISABLE KEYS */;
INSERT INTO `t_pilih` VALUES ('INV/20261126/01','BN 1611 XX',450000,1),('INV/20261126/02','BN 1663 PJ',300000,1),('INV/20261126/03','BN 1611 XX',450000,1),('INV/20261203/01','BN 1611 XX',450000,1);
/*!40000 ALTER TABLE `t_pilih` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `t_sewa`
--

DROP TABLE IF EXISTS `t_sewa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `t_sewa` (
  `kode_sewa` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `tgl_mulai` date NOT NULL,
  `tgl_selesai` date NOT NULL,
  `wkt_ambil` time NOT NULL,
  `status_sewa` enum('diajukan','disetujui','ditolak','aktif','selesai','batal','keranjang','lunas') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT 'keranjang',
  `user_plg` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  PRIMARY KEY (`kode_sewa`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `t_sewa`
--

LOCK TABLES `t_sewa` WRITE;
/*!40000 ALTER TABLE `t_sewa` DISABLE KEYS */;
INSERT INTO `t_sewa` VALUES ('INV/20261126/02','2026-11-26','2026-11-27','14:57:22','selesai','aisyah'),('INV/20261126/03','2026-11-26','2026-11-27','15:02:27','selesai','aisyah'),('INV/20261203/01','2026-12-03','2026-12-04','07:17:06','selesai','bella');
/*!40000 ALTER TABLE `t_sewa` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 13:43:53
