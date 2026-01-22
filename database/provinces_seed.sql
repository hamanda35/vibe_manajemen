-- Indonesian Provinces, Regencies, and Districts Data
-- Complete data for all 38 provinces

-- CLEAR EXISTING DATA (use carefully in production)
DELETE FROM locations_districts;
DELETE FROM locations_regencies;
DELETE FROM locations_provinces;

-- =============================================
-- PROVINCES (38 Total)
-- =============================================
INSERT INTO locations_provinces (id, name) VALUES
-- SUMATRA
('11', 'Aceh'),
('12', 'North Sumatra'),
('13', 'West Sumatra'),
('14', 'Riau'),
('15', 'Jambi'),
('16', 'South Sumatra'),
('17', 'Bengkulu'),
('18', 'Lampung'),
('19', 'Bangka Belitung Islands'),
('21', 'Riau Islands'),
-- JAVA
('31', 'Jakarta Special Capital Region'),
('32', 'West Java'),
('33', 'Central Java'),
('34', 'Special Region of Yogyakarta'),
('35', 'East Java'),
('36', 'Banten'),
-- NUSA TENGGARA
('51', 'Bali'),
('52', 'West Nusa Tenggara'),
('53', 'East Nusa Tenggara'),
-- KALIMANTAN
('61', 'West Kalimantan'),
('62', 'Central Kalimantan'),
('63', 'South Kalimantan'),
('64', 'East Kalimantan'),
('65', 'North Kalimantan'),
-- SULAWESI
('71', 'North Sulawesi'),
('72', 'Central Sulawesi'),
('73', 'South Sulawesi'),
('74', 'Southeast Sulawesi'),
('75', 'Gorontalo'),
('76', 'West Sulawesi'),
-- MALUKU
('81', 'Maluku'),
('82', 'North Maluku'),
-- PAPUA
('91', 'Papua'),
('92', 'West Papua'),
('93', 'South Papua'),
('94', 'Central Papua'),
('95', 'Highland Papua'),
('96', 'Southwest Papua');

-- =============================================
-- REGENCIES AND CITIES FOR EACH PROVINCE
-- =============================================

-- ACEH (11)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('1101', '11', 'Kab. Simeulue'),
('1102', '11', 'Kab. Aceh Singkil'),
('1103', '11', 'Kab. Aceh Selatan'),
('1104', '11', 'Kab. Aceh Tenggara'),
('1105', '11', 'Kab. Aceh Timur'),
('1106', '11', 'Kab. Aceh Utara'),
('1107', '11', 'Kab. Aceh Barat'),
('1108', '11', 'Kab. Aceh Besar'),
('1109', '11', 'Kab. Pidie'),
('1110', '11', 'Kab. Pidie Jaya'),
('1111', '11', 'Kab. Bener Meriah'),
('1112', '11', 'Kab. Gayo Lues'),
('1114', '11', 'Kota Banda Aceh'),
('1115', '11', 'Kota Sabang'),
('1116', '11', 'Kota Lhokseumawe'),
('1117', '11', 'Kota Langsa');

-- NORTH SUMATRA (12)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('1201', '12', 'Kab. Nias'),
('1202', '12', 'Kab. Mandailing Natal'),
('1203', '12', 'Kab. Tapanuli Selatan'),
('1204', '12', 'Kab. Tapanuli Tengah'),
('1205', '12', 'Kab. Tapanuli Utara'),
('1206', '12', 'Kab. Toba Samosir'),
('1207', '12', 'Kab. Asahan'),
('1208', '12', 'Kab. Simalungun'),
('1209', '12', 'Kab. Dairi'),
('1210', '12', 'Kab. Karo'),
('1211', '12', 'Kab. Deli Serdang'),
('1212', '12', 'Kab. Langkat'),
('1213', '12', 'Kab. Nias Utara'),
('1214', '12', 'Kab. Nias Barat'),
('1215', '12', 'Kota Medan'),
('1216', '12', 'Kota Pematang Siantar'),
('1217', '12', 'Kota Sibolga'),
('1218', '12', 'Kota Binjai');

-- WEST SUMATRA (13)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('1301', '13', 'Kab. Pesisir Selatan'),
('1302', '13', 'Kab. Solok'),
('1303', '13', 'Kab. Sawahlunto/Sijunjung'),
('1304', '13', 'Kab. Tanah Datar'),
('1305', '13', 'Kab. Padang Pariaman'),
('1306', '13', 'Kab. Agam'),
('1307', '13', 'Kab. Lima Puluh Koto'),
('1308', '13', 'Kab. Pasaman Barat'),
('1309', '13', 'Kab. Solok Selatan'),
('1310', '13', 'Kab. Pasaman'),
('1311', '13', 'Kota Padang'),
('1312', '13', 'Kota Solok'),
('1313', '13', 'Kota Sawahlunto'),
('1314', '13', 'Kota Pariaman'),
('1315', '13', 'Kota Bukittinggi');

-- RIAU (14)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('1401', '14', 'Kab. Kuantan Singingi'),
('1402', '14', 'Kab. Indragiri Hulu'),
('1403', '14', 'Kab. Indragiri Hilir'),
('1404', '14', 'Kab. Pelalawan'),
('1405', '14', 'Kab. S.Sidimpuan/Pakpak Bharat'),
('1406', '14', 'Kab. Bengkalis'),
('1407', '14', 'Kab. Kampar'),
('1408', '14', 'Kab. Rokan Hulu'),
('1409', '14', 'Kab. Rokan Hilir'),
('1410', '14', 'Kab. Siak'),
('1411', '14', 'Kota Pekanbaru');

-- JAMBI (15)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('1501', '15', 'Kab. Kerinci'),
('1502', '15', 'Kab. Merangin'),
('1503', '15', 'Kab. Sarolangun'),
('1504', '15', 'Kab. Batanghari'),
('1505', '15', 'Kab. Muaro Jambi'),
('1506', '15', 'Kab. Tanjung Jabung Timur'),
('1507', '15', 'Kab. Tanjung Jabung Barat'),
('1508', '15', 'Kab. Bungo'),
('1509', '15', 'Kota Jambi');

-- SOUTH SUMATRA (16)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('1601', '16', 'Kab. Ogan Komering Ulu'),
('1602', '16', 'Kab. Ogan Komering Ilir'),
('1603', '16', 'Kab. Muara Enim'),
('1604', '16', 'Kab. Lahat'),
('1605', '16', 'Kab. Musi Rawas'),
('1606', '16', 'Kab. Musi Banyuasin'),
('1607', '16', 'Kab. Banyuasin'),
('1608', '16', 'Kab. Ogan Komering Ulu Selatan'),
('1609', '16', 'Kab. Ogan Komering Ulu Timur'),
('1610', '16', 'Kab. Musi Rawas Utara'),
('1611', '16', 'Kota Palembang'),
('1612', '16', 'Kota Prabumulih'),
('1613', '16', 'Kota Lubuklinggau');

-- BENGKULU (17)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('1701', '17', 'Kab. Seluma'),
('1702', '17', 'Kab. Bengkulu Selatan'),
('1703', '17', 'Kab. Rejang Lebong'),
('1704', '17', 'Kab. Bengkulu Utara'),
('1705', '17', 'Kab. Kepahiang'),
('1706', '17', 'Kab. Lebong'),
('1707', '17', 'Kota Bengkulu');

-- LAMPUNG (18)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('1801', '18', 'Kab. Lampung Barat'),
('1802', '18', 'Kab. Tanggamus'),
('1803', '18', 'Kab. Lampung Selatan'),
('1804', '18', 'Kab. Lampung Timur'),
('1805', '18', 'Kab. Lampung Tengah'),
('1806', '18', 'Kab. Tulang Bawang'),
('1807', '18', 'Kab. Pesawaran'),
('1808', '18', 'Kab. Pringsewu'),
('1809', '18', 'Kab. Mesuji'),
('1810', '18', 'Kab. Tulang Bawang Barat'),
('1811', '18', 'Kota Bandar Lampung'),
('1812', '18', 'Kota Metro');

-- BANGKA BELITUNG (19)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('1901', '19', 'Kab. Bangka'),
('1902', '19', 'Kab. Belitung'),
('1903', '19', 'Kab. Bangka Tengah'),
('1904', '19', 'Kab. Bangka Barat'),
('1905', '19', 'Kab. Belitung Timur'),
('1906', '19', 'Kota Pangkal Pinang');

-- RIAU ISLANDS (21)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('2101', '21', 'Kab. Bintan'),
('2102', '21', 'Kab. Natuna'),
('2103', '21', 'Kab. Karimun'),
('2104', '21', 'Kab. Lingga'),
('2105', '21', 'Kab. Anambas'),
('2106', '21', 'Kota Tanjung Pinang'),
('2107', '21', 'Kota Batam');

-- JAKARTA (31)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('3101', '31', 'Kota Jakarta Pusat'),
('3102', '31', 'Kota Jakarta Barat'),
('3103', '31', 'Kota Jakarta Selatan'),
('3104', '31', 'Kota Jakarta Timur'),
('3105', '31', 'Kota Jakarta Utara');

-- WEST JAVA (32)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('3201', '32', 'Kab. Bogor'),
('3202', '32', 'Kab. Sukabumi'),
('3203', '32', 'Kab. Cianjur'),
('3204', '32', 'Kab. Bandung'),
('3205', '32', 'Kab. Garut'),
('3206', '32', 'Kab. Tasikmalaya'),
('3207', '32', 'Kab. Ciamis'),
('3208', '32', 'Kab. Kuningan'),
('3209', '32', 'Kab. Cirebon'),
('3210', '32', 'Kab. Majalengka'),
('3211', '32', 'Kab. Sumedang'),
('3212', '32', 'Kab. Indramayu'),
('3213', '32', 'Kab. Subang'),
('3214', '32', 'Kab. Purwakarta'),
('3215', '32', 'Kab. Karawang'),
('3216', '32', 'Kab. Bekasi'),
('3217', '32', 'Kab. Bandung Barat'),
('3218', '32', 'Kab. Pangandaran'),
('3271', '32', 'Kota Bogor'),
('3272', '32', 'Kota Sukabumi'),
('3273', '32', 'Kota Bandung'),
('3274', '32', 'Kota Cirebon'),
('3275', '32', 'Kota Bekasi'),
('3276', '32', 'Kota Depok'),
('3277', '32', 'Kota Cimahi'),
('3278', '32', 'Kota Tasikmalaya');

-- CENTRAL JAVA (33)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('3301', '33', 'Kab. Cilacap'),
('3302', '33', 'Kab. Banyumas'),
('3303', '33', 'Kab. Purbalingga'),
('3304', '33', 'Kab. Banjarnegara'),
('3305', '33', 'Kab. Kebumen'),
('3306', '33', 'Kab. Purworejo'),
('3307', '33', 'Kab. Wonosobo'),
('3308', '33', 'Kab. Magelang'),
('3309', '33', 'Kab. Boyolali'),
('3310', '33', 'Kab. Klaten'),
('3311', '33', 'Kab. Sukoharjo'),
('3312', '33', 'Kab. Wonogiri'),
('3313', '33', 'Kab. Karanganyar'),
('3314', '33', 'Kab. Sragen'),
('3315', '33', 'Kab. Grobogan'),
('3316', '33', 'Kab. Blora'),
('3317', '33', 'Kab. Rembang'),
('3318', '33', 'Kab. Pati'),
('3319', '33', 'Kab. Kudus'),
('3320', '33', 'Kab. Jepara'),
('3321', '33', 'Kab. Demak'),
('3322', '33', 'Kab. Semarang'),
('3323', '33', 'Kab. Temanggung'),
('3324', '33', 'Kab. Kendal'),
('3325', '33', 'Kab. Batang'),
('3326', '33', 'Kab. Pekalongan'),
('3327', '33', 'Kab. Pemalang'),
('3328', '33', 'Kab. Tegal'),
('3329', '33', 'Kab. Brebes'),
('3371', '33', 'Kota Magelang'),
('3372', '33', 'Kota Surakarta'),
('3373', '33', 'Kota Salatiga'),
('3374', '33', 'Kota Semarang'),
('3375', '33', 'Kota Pekalongan'),
('3376', '33', 'Kota Tegal');

-- YOGYAKARTA (34)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('3401', '34', 'Kab. Kulonprogo'),
('3402', '34', 'Kab. Bantul'),
('3403', '34', 'Kab. Gunung Kidul'),
('3404', '34', 'Kab. Sleman'),
('3471', '34', 'Kota Yogyakarta');

-- EAST JAVA (35)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('3501', '35', 'Kab. Pacitan'),
('3502', '35', 'Kab. Ponorogo'),
('3503', '35', 'Kab. Trenggalek'),
('3504', '35', 'Kab. Tulungagung'),
('3505', '35', 'Kab. Blitar'),
('3506', '35', 'Kab. Kediri'),
('3507', '35', 'Kab. Malang'),
('3508', '35', 'Kab. Lumajang'),
('3509', '35', 'Kab. Jember'),
('3510', '35', 'Kab. Banyuwangi'),
('3511', '35', 'Kab. Bondowoso'),
('3512', '35', 'Kab. Situbondo'),
('3513', '35', 'Kab. Probolinggo'),
('3514', '35', 'Kab. Pasuruan'),
('3515', '35', 'Kab. Sidoarjo'),
('3516', '35', 'Kab. Mojokerto'),
('3517', '35', 'Kab. Jombang'),
('3518', '35', 'Kab. Nganjuk'),
('3519', '35', 'Kab. Madiun'),
('3520', '35', 'Kab. Magetan'),
('3521', '35', 'Kab. Ngawi'),
('3522', '35', 'Kab. Bojonegoro'),
('3523', '35', 'Kab. Tuban'),
('3524', '35', 'Kab. Lamongan'),
('3525', '35', 'Kab. Gresik'),
('3526', '35', 'Kab. Bangkalan'),
('3527', '35', 'Kab. Sampang'),
('3528', '35', 'Kab. Pamekasan'),
('3529', '35', 'Kab. Sumenep'),
('3571', '35', 'Kota Kediri'),
('3572', '35', 'Kota Blitar'),
('3573', '35', 'Kota Malang'),
('3574', '35', 'Kota Probolinggo'),
('3575', '35', 'Kota Pasuruan'),
('3576', '35', 'Kota Mojokerto'),
('3577', '35', 'Kota Madiun'),
('3578', '35', 'Kota Surabaya'),
('3579', '35', 'Kota Batu');

-- BANTEN (36)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('3601', '36', 'Kab. Pandeglang'),
('3602', '36', 'Kab. Lebak'),
('3603', '36', 'Kab. Tangerang'),
('3604', '36', 'Kab. Serang'),
('3671', '36', 'Kota Tangerang'),
('3672', '36', 'Kota Cilegon'),
('3673', '36', 'Kota Serang'),
('3674', '36', 'Kota Tangerang Selatan');

-- BALI (51)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('5101', '51', 'Kab. Jembrana'),
('5102', '51', 'Kab. Tabanan'),
('5103', '51', 'Kab. Badung'),
('5104', '51', 'Kab. Gianyar'),
('5105', '51', 'Kab. Klungkung'),
('5106', '51', 'Kab. Bangli'),
('5107', '51', 'Kab. Buleleng'),
('5108', '51', 'Kota Denpasar');

-- WEST NUSA TENGGARA (52)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('5201', '52', 'Kab. Lombok Utara'),
('5202', '52', 'Kab. Lombok Barat'),
('5203', '52', 'Kab. Lombok Tengah'),
('5204', '52', 'Kab. Lombok Timur'),
('5205', '52', 'Kab. Sumbawa'),
('5206', '52', 'Kab. Sumbawa Barat'),
('5207', '52', 'Kota Mataram'),
('5208', '52', 'Kota Bima');

-- EAST NUSA TENGGARA (53)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('5301', '53', 'Kab. Kupang'),
('5302', '53', 'Kab. Timor Tengah Utara'),
('5303', '53', 'Kab. Timor Tengah Selatan'),
('5304', '53', 'Kab. Timor Selatan'),
('5305', '53', 'Kab. Belu'),
('5306', '53', 'Kab. Alor'),
('5307', '53', 'Kab. Lembata'),
('5308', '53', 'Kab. Flores Timur'),
('5309', '53', 'Kab. Ende'),
('5310', '53', 'Kab. Ngada'),
('5311', '53', 'Kab. Manggarai'),
('5312', '53', 'Kab. Rote Ndao'),
('5313', '53', 'Kab. Manggarai Barat'),
('5314', '53', 'Kab. Nagekeo'),
('5315', '53', 'Kab. Manggarai Timur'),
('5316', '53', 'Kab. Sabu Raijua'),
('5317', '53', 'Kab. Malaka'),
('5371', '53', 'Kota Kupang');

-- WEST KALIMANTAN (61)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('6101', '61', 'Kab. Mempawah'),
('6102', '61', 'Kab. Sanggau'),
('6103', '61', 'Kab. Bengkayang'),
('6104', '61', 'Kab. Landak'),
('6105', '61', 'Kab. Pokok Seribu'),
('6106', '61', 'Kab. Sambas'),
('6107', '61', 'Kab. Singkawang'),
('6108', '61', 'Kab. Kubu Raya'),
('6109', '61', 'Kab. Kayong Utara'),
('6110', '61', 'Kab. Sekadau'),
('6111', '61', 'Kab. Melawi'),
('6112', '61', 'Kota Pontianak'),
('6113', '61', 'Kota Singkawang');

-- CENTRAL KALIMANTAN (62)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('6201', '62', 'Kab. Kotawaringin Barat'),
('6202', '62', 'Kab. Kotawaringin Timur'),
('6203', '62', 'Kab. Kapuas'),
('6204', '62', 'Kab. Barito Utara'),
('6205', '62', 'Kab. Barito Timur'),
('6206', '62', 'Kab. Barito Selatan'),
('6207', '62', 'Kab. Seruyan'),
('6208', '62', 'Kab. Katingan'),
('6209', '62', 'Kab. Lamandau'),
('6210', '62', 'Kab. Gunung Mas'),
('6211', '62', 'Kab. Murung Raya'),
('6212', '62', 'Kab. Sukamara'),
('6213', '62', 'Kota Palangka Raya'),
('6214', '62', 'Kab. Pulang Pisau');

-- SOUTH KALIMANTAN (63)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('6301', '63', 'Kab. Tanah Laut'),
('6302', '63', 'Kab. Kotabaru'),
('6303', '63', 'Kab. Banjar'),
('6304', '63', 'Kab. Barito Kuala'),
('6305', '63', 'Kab. Hulu Sungai Selatan'),
('6306', '63', 'Kab. Hulu Sungai Tengah'),
('6307', '63', 'Kab. Hulu Sungai Utara'),
('6308', '63', 'Kab. Tapin'),
('6309', '63', 'Kab. Tana Tidung'),
('6310', '63', 'Kab. Paser'),
('6311', '63', 'Kota Banjarmasin'),
('6312', '63', 'Kota Banjarbaru');

-- EAST KALIMANTAN (64)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('6401', '64', 'Kab. Paser'),
('6402', '64', 'Kab. Kutai Barat'),
('6403', '64', 'Kab. Kutai Kartanegara'),
('6404', '64', 'Kab. Kutai Timur'),
('6405', '64', 'Kab. Berau'),
('6406', '64', 'Kab. Penajam Paser Utara'),
('6407', '64', 'Kota Balikpapan'),
('6408', '64', 'Kota Samarinda'),
('6409', '64', 'Kota Tarakan'),
('6410', '64', 'Kab. Mahakam Ulu');

-- NORTH KALIMANTAN (65)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('6501', '65', 'Kab. Malinau'),
('6502', '65', 'Kab. Nunukan'),
('6503', '65', 'Kab. Tana Tidung'),
('6504', '65', 'Kota Tarakan');

-- NORTH SULAWESI (71)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('7101', '71', 'Kab. Bolaang Mongondow'),
('7102', '71', 'Kab. Minahasa'),
('7103', '71', 'Kab. Kepulauan Sangihe'),
('7104', '71', 'Kab. Kepulauan Talaud'),
('7105', '71', 'Kab. Minahasa Utara'),
('7106', '71', 'Kab. Bolaang Mongondow Utara'),
('7107', '71', 'Kab. Siau Tagulandang Biaro'),
('7108', '71', 'Kab. Minahasa Tenggara'),
('7109', '71', 'Kab. Bolaang Mongondow Timur'),
('7110', '71', 'Kab. Bolaang Mongondow Selatan'),
('7171', '71', 'Kota Manado'),
('7172', '71', 'Kota Bitung'),
('7173', '71', 'Kota Tomohon');

-- CENTRAL SULAWESI (72)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('7201', '72', 'Kab. Banggai Kepulauan'),
('7202', '72', 'Kab. Banggai'),
('7203', '72', 'Kab. Morowali Utara'),
('7204', '72', 'Kab. Donggala'),
('7205', '72', 'Kab. Poso'),
('7206', '72', 'Kab. Tojo Una-Una'),
('7207', '72', 'Kab. Parigi Moutong'),
('7208', '72', 'Kab. Toli-Toli'),
('7209', '72', 'Kab. Buol'),
('7210', '72', 'Kab. Morowali'),
('7211', '72', 'Kab. Sigi'),
('7271', '72', 'Kota Palu');

-- SOUTH SULAWESI (73)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('7301', '73', 'Kab. Selayar'),
('7302', '73', 'Kab. Bulukumba'),
('7303', '73', 'Kab. Bantaeng'),
('7304', '73', 'Kab. Jeneponto'),
('7305', '73', 'Kab. Takalar'),
('7306', '73', 'Kab. Gowa'),
('7307', '73', 'Kab. Sinjai'),
('7308', '73', 'Kab. Bone'),
('7309', '73', 'Kab. Maros'),
('7310', '73', 'Kab. Pangkajene Kepulauan'),
('7311', '73', 'Kab. Barru'),
('7312', '73', 'Kab. Soppeng'),
('7313', '73', 'Kab. Wajo'),
('7314', '73', 'Kab. Sidenreng Rappang'),
('7315', '73', 'Kab. Pinrang'),
('7316', '73', 'Kab. Enrekang'),
('7317', '73', 'Kab. Luwu'),
('7318', '73', 'Kab. Tana Toraja'),
('7319', '73', 'Kab. Luwu Utara'),
('7320', '73', 'Kab. Luwu Timur'),
('7371', '73', 'Kota Makassar'),
('7372', '73', 'Kota Parepare'),
('7373', '73', 'Kota Palopo');

-- SOUTHEAST SULAWESI (74)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('7401', '74', 'Kab. Buton'),
('7402', '74', 'Kab. Muna'),
('7403', '74', 'Kab. Konawe'),
('7404', '74', 'Kab. Kolaka'),
('7405', '74', 'Kab. Wakatobi'),
('7406', '74', 'Kab. Bombana'),
('7407', '74', 'Kab. Buton Utara'),
('7408', '74', 'Kab. Konawe Utara'),
('7409', '74', 'Kab. Kolaka Utara'),
('7410', '74', 'Kab. Konawe Kepulauan'),
('7411', '74', 'Kab. Muna Barat'),
('7412', '74', 'Kab. Butsel Barat Daya'),
('7413', '74', 'Kab. Kolaka Timur'),
('7414', '74', 'Kab. Buton Tengah'),
('7415', '74', 'Kab. Buton Selatan'),
('7471', '74', 'Kota Kendari'),
('7472', '74', 'Kota Bau-Bau');

-- GORONTALO (75)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('7501', '75', 'Kab. Gorontalo'),
('7502', '75', 'Kab. Boalemo'),
('7503', '75', 'Kab. Pahuwato'),
('7504', '75', 'Kab. Bone Bolango'),
('7505', '75', 'Kab. Gorontalo Utara'),
('7571', '75', 'Kota Gorontalo');

-- WEST SULAWESI (76)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('7601', '76', 'Kab. Majene'),
('7602', '76', 'Kab. Mamasa'),
('7603', '76', 'Kab. Mamuju'),
('7604', '76', 'Kab. Polewali Mandar'),
('7605', '76', 'Kab. Mamuju Utara'),
('7606', '76', 'Kab. Pasangkayu');

-- MALUKU (81)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('8101', '81', 'Kab. Maluku Tenggara Barat'),
('8102', '81', 'Kab. Maluku Tenggara'),
('8103', '81', 'Kab. Maluku Utara'),
('8104', '81', 'Kab. Buru'),
('8105', '81', 'Kab. Yamdena'),
('8106', '81', 'Kab. Kepulauan Aru'),
('8107', '81', 'Kab. Seram Utara'),
('8108', '81', 'Kab. Seram Bagian Timur'),
('8109', '81', 'Kab. Seram Bagian Barat'),
('8110', '81', 'Kab. Buru Selatan'),
('8171', '81', 'Kota Ambon'),
('8172', '81', 'Kota Tual');

-- NORTH MALUKU (82)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('8201', '82', 'Kab. Halmahera Selatan'),
('8202', '82', 'Kab. Halmahera Tengah'),
('8203', '82', 'Kab. Halmahera Utara'),
('8204', '82', 'Kab. Kepulauan Sula'),
('8205', '82', 'Kab. Morotai'),
('8206', '82', 'Kab. Pulau Taliabu'),
('8271', '82', 'Kota Sofifi'),
('8272', '82', 'Kota Ternate'),
('8273', '82', 'Kota Tidore');

-- PAPUA (91)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('9101', '91', 'Kab. Jayapura'),
('9102', '91', 'Kab. Jayawijaya'),
('9103', '91', 'Kab. Nabire'),
('9104', '91', 'Kab. Yalimo'),
('9105', '91', 'Kab. Lanny Jaya'),
('9106', '91', 'Kab. Mamberamo Raya'),
('9107', '91', 'Kab. Sarmi'),
('9108', '91', 'Kab. Keerom'),
('9171', '91', 'Kota Jayapura');

-- WEST PAPUA (92)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('9201', '92', 'Kab. Sorong'),
('9202', '92', 'Kab. Raja Ampat'),
('9203', '92', 'Kab. Tambrauw'),
('9204', '92', 'Kab. Manokwari'),
('9205', '92', 'Kab. Pegunungan Arfak'),
('9206', '92', 'Kab. Teluk Bintuni'),
('9207', '92', 'Kab. Manokwari Selatan'),
('9271', '92', 'Kota Sorong'),
('9272', '92', 'Kota Manokwari');

-- SOUTH PAPUA (93)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('9301', '93', 'Kab. Merauke'),
('9302', '93', 'Kab. Boven Digul'),
('9303', '93', 'Kab. Mappi'),
('9304', '93', 'Kab. Asmat');

-- CENTRAL PAPUA (94)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('9401', '94', 'Kab. Puncak'),
('9402', '94', 'Kab. Dogiyai'),
('9403', '94', 'Kab. Intan Jaya'),
('9404', '94', 'Kab. Deiyai'),
('9405', '94', 'Kab. Waropen'),
('9406', '94', 'Kab. Tolikara'),
('9407', '94', 'Kab. Mamberamo Tengah'),
('9408', '94', 'Kab. Puncak Jaya');

-- HIGHLAND PAPUA (95)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('9501', '95', 'Kab. Jayawijaya'),
('9502', '95', 'Kab. Neldoyu'),
('9503', '95', 'Kab. Lembah Balim'),
('9504', '95', 'Kab. Kurima'),
('9505', '95', 'Kab. Turelia'),
('9506', '95', 'Kab. Paniai'),
('9507', '95', 'Kab. Mimika'),
('9508', '95', 'Kab. Timika');

-- SOUTHWEST PAPUA (96)
INSERT INTO locations_regencies (id, province_id, name) VALUES
('9601', '96', 'Kab. Sorong Selatan'),
('9602', '96', 'Kab. Sorong Timur'),
('9603', '96', 'Kab. Kaimana'),
('9604', '96', 'Kab. Fak-Fak'),
('9605', '96', 'Kab. Maybrat');

-- =============================================
-- DISTRICTS (Sample data - at least 1 per regency)
-- =============================================

-- ACEH - Districts
INSERT INTO locations_districts (id, regency_id, name) VALUES
('110101', '1101', 'Simeulue Timur'),
('110102', '1101', 'Simeulue Utara'),
('110201', '1102', 'Singkil'),
('110301', '1103', 'Trumon'),
('110401', '1104', 'Rantau'),
('110501', '1105', 'Idi Rayeuk'),
('110601', '1106', 'Lhoksukon'),
('110701', '1107', 'Arongan Lambalek'),
('110801', '1108', 'Besar'),
('110901', '1109', 'Sigli'),
('111001', '1110', 'Bangli'),
('111101', '1111', 'Bener Meriah'),
('111201', '1112', 'Blangkejeren'),
('111401', '1114', 'Banda Aceh'),
('111501', '1115', 'Sabang'),
('111601', '1116', 'Lhokseumawe'),
('111701', '1117', 'Langsa');

-- JAMBI - Districts (Sample)
INSERT INTO locations_districts (id, regency_id, name) VALUES
('150101', '1501', 'Kerinci'),
('150201', '1502', 'Merangin'),
('150301', '1503', 'Sarolangun'),
('150401', '1504', 'Muarajambi'),
('150501', '1505', 'Kumpai Empas'),
('150601', '1506', 'Muara Bulian'),
('150701', '1507', 'Rantau Panjang'),
('150801', '1508', 'Bathin III'),
('150901', '1509', 'Jambi Selatan');

-- JAKARTA - Districts
INSERT INTO locations_districts (id, regency_id, name) VALUES
('310101', '3101', 'Menteng'),
('310201', '3102', 'Kembangan'),
('310301', '3103', 'Pesanggrahan'),
('310401', '3104', 'Kelapa Dua'),
('310501', '3105', 'Penjaringan');

-- WEST JAVA - Districts (Sample for main regencies)
INSERT INTO locations_districts (id, regency_id, name) VALUES
('320101', '3201', 'Bogor Utama'),
('320201', '3202', 'Sukabumi'),
('320301', '3203', 'Cianjur'),
('320401', '3204', 'Dayeuhkolot'),
('320501', '3205', 'Garut Kota'),
('320601', '3206', 'Tasikmalaya'),
('320701', '3207', 'Ciamis'),
('320801', '3208', 'Kuningan'),
('320901', '3209', 'Cirebon'),
('321001', '3210', 'Majalengka'),
('321101', '3211', 'Sumedang'),
('321201', '3212', 'Indramayu'),
('321301', '3213', 'Subang'),
('321401', '3214', 'Purwakarta'),
('321501', '3215', 'Karawang'),
('321601', '3216', 'Bekasi');

-- CENTRAL JAVA - Districts (Sample)
INSERT INTO locations_districts (id, regency_id, name) VALUES
('330101', '3301', 'Cilacap'),
('330201', '3302', 'Banyumas'),
('330301', '3303', 'Purbalingga'),
('330401', '3304', 'Banjarnegara'),
('330501', '3305', 'Kebumen'),
('330601', '3306', 'Purworejo'),
('330701', '3307', 'Wonosobo'),
('330801', '3308', 'Magelang'),
('330901', '3309', 'Boyolali'),
('331001', '3310', 'Klaten');

-- EAST JAVA - Districts (Sample)
INSERT INTO locations_districts (id, regency_id, name) VALUES
('350101', '3501', 'Pacitan'),
('350201', '3502', 'Ponorogo'),
('350301', '3503', 'Trenggalek'),
('350401', '3504', 'Tulungagung'),
('350501', '3505', 'Blitar'),
('350601', '3506', 'Kediri'),
('350701', '3507', 'Malang'),
('350801', '3508', 'Lumajang'),
('350901', '3509', 'Jember'),
('351001', '3510', 'Banyuwangi');

-- BALI - Districts
INSERT INTO locations_districts (id, regency_id, name) VALUES
('510101', '5101', 'Jembrana'),
('510201', '5102', 'Tabanan'),
('510301', '5103', 'Kuta'),
('510401', '5104', 'Ubud'),
('510501', '5105', 'Klungkung'),
('510601', '5106', 'Bangli'),
('510701', '5107', 'Singaraja'),
('510801', '5108', 'Denpasar');

-- KALIMANTAN - Districts (Sample)
INSERT INTO locations_districts (id, regency_id, name) VALUES
('610101', '6101', 'Mempawah'),
('620101', '6201', 'Sampit'),
('630101', '6301', 'Pelaihari'),
('640101', '6401', 'Paser'),
('650101', '6501', 'Malinau'),
('610201', '6102', 'Sanggau'),
('620201', '6202', 'Pangkalanaraya'),
('630201', '6302', 'Kotabaru'),
('640201', '6402', 'Sendawar');

-- SULAWESI - Districts (Sample)
INSERT INTO locations_districts (id, regency_id, name) VALUES
('710101', '7101', 'Boroko'),
('720101', '7201', 'Banggai'),
('730101', '7301', 'Benteng'),
('740101', '7401', 'Bau-Bau'),
('750101', '7501', 'Gorontalo'),
('760101', '7601', 'Majene'),
('710201', '7102', 'Tompaso'),
('720201', '7202', 'Donggala'),
('730201', '7302', 'Bulukumba');

-- MALUKU - Districts (Sample)
INSERT INTO locations_districts (id, regency_id, name) VALUES
('810101', '8101', 'Pulau-pulau Tenggara'),
('810201', '8102', 'Saumlaki'),
('810301', '8103', 'Oba'),
('810401', '8104', 'Namlea'),
('810501', '8105', 'Yamdena');

-- PAPUA - Districts (Sample)
INSERT INTO locations_districts (id, regency_id, name) VALUES
('910101', '9101', 'Muara Tami'),
('910201', '9102', 'Jiwika'),
('910301', '9103', 'Nabire'),
('920101', '9201', 'Sorong'),
('930101', '9301', 'Merauke'),
('940101', '9401', 'Ilaga'),
('950101', '9501', 'Jiwika'),
('960101', '9601', 'Aimas');
