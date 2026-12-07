-- 05_form_yanitlari.sql : Google Form cevaplarının MySQL karşılığı (KURGUSAL örnek veri, 150 satır)
USE lab_envanter;

CREATE TABLE IF NOT EXISTS form_yanitlari (
  yanit_id      INT AUTO_INCREMENT PRIMARY KEY,
  zaman_damgasi DATETIME NOT NULL,
  bildiren_tipi VARCHAR(20) NOT NULL,
  ad_soyad      VARCHAR(60) NOT NULL,
  etiket_no     VARCHAR(10) NOT NULL,
  sorun_turu    VARCHAR(20) NOT NULL,
  aciklama      VARCHAR(200),
  aciliyet      VARCHAR(10) NULL,
  FOREIGN KEY (etiket_no) REFERENCES bilgisayarlar(etiket_no)
);

INSERT INTO form_yanitlari (zaman_damgasi,bildiren_tipi,ad_soyad,etiket_no,sorun_turu,aciklama,aciliyet) VALUES
('2026-11-02 09:12:29','Öğrenci','Ayşe Polat','PC-07','Mouse','Mouse tıklamıyor','Orta'),
('2026-11-02 09:15:13','Öğrenci','Gizem Koç','PC-18','Ağ','Ağ sürücüsüne erişemiyorum','Düşük'),
('2026-11-02 11:13:03','Öğrenci','Kaan Yılmaz','PC-05','Mouse','İmleç takılıyor','Düşük'),
('2026-11-02 13:24:47','Öğrenci','Yusuf Acar','PC-07','Mouse','Mouse tıklamıyor','Orta'),
('2026-11-02 13:38:55','Öğrenci','Elif Bulut','PC-21','Mouse','Mouse bazen donuyor','Orta'),
('2026-11-02 14:33:27','Öğrenci','Can Güneş','PC-18','Ağ','İnternet çok yavaş','Orta'),
('2026-11-03 09:22:37','Öğrenci','Ayşe Polat','PC-18','Ağ','Wi-Fi/ağ simgesinde ünlem var','Yüksek'),
('2026-11-03 10:43:09','Öğrenci','Can Güneş','PC-21','Ağ','Ağ sürücüsüne erişemiyorum','Orta'),
('2026-11-03 13:59:55','Öğrenci','Furkan Koç','PC-14','Yazılım','Ofis programı açılmıyor',NULL),
('2026-11-03 16:39:16','Öğretim Elemanı','Dr. Ali Vural','PC-25','Klavye','Tuşlar yapışıyor','Orta'),
('2026-11-04 08:43:29','Öğrenci','Pınar Tekin','PC-22','Diğer','Monitör görüntüsü titriyor','Orta'),
('2026-11-04 14:42:27','Öğrenci','Pınar Tekin','PC-12','Ağ','Mouse tıklamıyor','Düşük'),
('2026-11-05 08:26:11','Öğrenci','Sevgi Tekin','PC-09','Klavye','Bazı tuşlar çalışmıyor','Orta'),
('2026-11-05 09:22:15','Öğrenci','Büşra Güneş','PC-14','Yazılım','Ofis programı açılmıyor','Düşük'),
('2026-11-05 09:22:45','Öğrenci','Onur Demir','PC-30','Ağ','Wi-Fi/ağ simgesinde ünlem var','Yüksek'),
('2026-11-05 09:48:21','Öğrenci','Can Güneş','PC-09','Klavye','Klavyede harfler yanlış çıkıyor','Orta'),
('2026-11-05 13:25:41','Öğrenci','Onur Şahin','PC-12','Mouse','Mouse tekerleği çalışmıyor','Orta'),
('2026-11-05 14:51:41','Öğrenci','Burak Acar','PC-21','Mouse','Mouse tekerleği çalışmıyor','Yüksek'),
('2026-11-05 15:35:42','Öğrenci','Yusuf Acar','PC-09','Klavye','Klavyede harfler yanlış çıkıyor','Düşük'),
('2026-11-05 16:50:27','Öğrenci','Büşra Güneş','PC-18','Ağ','Ağ bağlantısı yok','Yüksek'),
('2026-11-05 17:23:51','Öğrenci','Zeynep Aksoy','PC-21','Mouse','Mouse hiç çalışmıyor','Düşük'),
('2026-11-05 17:34:33','Öğrenci','Büşra Aksoy','PC-18','Ağ','İnternete bağlanamıyorum','Orta'),
('2026-11-06 08:06:25','Öğrenci','Elif Demir','PC-07','Ağ','Hem internet yok hem de mouse tıklamıyor','Düşük'),
('2026-11-06 08:18:49','Öğrenci','Pınar Kurt','PC-22','Diğer','Monitör görüntüsü titriyor','Yüksek'),
('2026-11-06 11:20:10','Öğrenci','Ece Tekin','PC-14','Yazılım','Program donuyor','Yüksek'),
('2026-11-06 17:03:51','Öğrenci','Gizem Acar','PC-25','Klavye','Hem bazı tuşlar çalışmıyor hem de mouse çalışmıyor','Orta'),
('2026-11-06 17:21:41','Öğrenci','Ayşe Erdem','PC-21','Mouse','İmleç takılıyor','Orta'),
('2026-11-06 17:35:45','Öğrenci','Can Kurt','PC-12','Mouse','İmleç takılıyor',NULL),
('2026-11-07 08:54:09','Öğrenci','Elif Demir','PC-07','Mouse','Mouse tıklamıyor','Orta'),
('2026-11-07 09:11:13','Öğrenci','Sevgi Kurt','PC-07','Ağ','Mouse tekerleği çalışmıyor','Orta'),
('2026-11-07 09:35:55','Öğrenci','Tuna Bulut','PC-21','Mouse','Mouse tıklamıyor','Yüksek'),
('2026-11-07 09:39:35','Öğrenci','Arda Tekin','PC-22','Diğer','Monitör görüntüsü titriyor','Düşük'),
('2026-11-07 10:12:35','Öğrenci','Pınar Kurt','PC-18','Ağ','İnternete bağlanamıyorum','Düşük'),
('2026-11-07 12:47:34','Öğrenci','Tuna Erdem','PC-18','Ağ','İnternete bağlanamıyorum','Düşük'),
('2026-11-07 16:19:02','Öğrenci','Ayşe Polat','PC-12','Ağ','Ağ bağlantısı yok','Yüksek'),
('2026-11-07 17:25:45','Öğrenci','Deniz Bulut','PC-07','Mouse','Mouse tekerleği çalışmıyor','Düşük'),
('2026-11-08 08:26:19','Öğrenci','Tuna Bulut','PC-05','Mouse','Mouse bazen donuyor','Düşük'),
('2026-11-08 08:29:15','Öğretim Elemanı','Doç. Dr. Mehmet Yurt','PC-18','Ağ','Ağ sürücüsüne erişemiyorum','Düşük'),
('2026-11-08 09:37:30','Öğretim Elemanı','Arş. Gör. Zeynep Hacı','PC-18','Ağ','Bağlantı sürekli kopuyor','Orta'),
('2026-11-08 10:23:30','Öğretim Elemanı','Dr. Ali Vural','PC-12','Mouse','Mouse bazen donuyor','Düşük'),
('2026-11-08 14:07:29','Öğrenci','Arda Tekin','PC-12','Ağ','Wi-Fi/ağ simgesinde ünlem var','Orta'),
('2026-11-08 16:48:21','Öğrenci','Ayşe Polat','PC-25','Klavye','Klavye yanıt vermiyor','Orta'),
('2026-11-09 08:00:26','Öğrenci','Gizem Koç','PC-14','Yazılım','Ders yazılımı açılmıyor','Orta'),
('2026-11-09 11:42:31','Öğrenci','Elif Bulut','PC-21','Mouse','İmleç takılıyor','Düşük'),
('2026-11-09 17:33:11','Öğrenci','Tuna Bulut','PC-12','Ağ','İnternet çok yavaş','Orta'),
('2026-11-10 08:02:47','Öğrenci','Pınar Tekin','PC-05','Mouse','Mouse bazen donuyor',NULL),
('2026-11-10 10:33:17','Öğrenci','Ayşe Erdem','PC-07','Ağ','İnternete bağlanamıyorum',NULL),
('2026-11-10 10:59:58','Öğrenci','Furkan Bulut','PC-21','Mouse','Mouse bazen donuyor','Düşük'),
('2026-11-10 11:00:18','Öğrenci','Merve Çelik','PC-25','Klavye','Mouse bazen donuyor','Orta'),
('2026-11-10 12:52:11','Öğrenci','Oğuz Güneş','PC-07','Ağ','Hem internet yok hem de mouse tıklamıyor','Düşük'),
('2026-11-10 13:31:08','Öğrenci','Oğuz Güneş','PC-03','Ağ','Ağ bağlantısı yok','Düşük'),
('2026-11-10 13:48:01','Öğrenci','Elif Bulut','PC-07','Mouse','İmleç takılıyor','Düşük'),
('2026-11-10 14:50:06','Öğrenci','Ayşe Erdem','PC-05','Mouse','Mouse tıklamıyor','Yüksek'),
('2026-11-10 16:14:12','Öğretim Elemanı','Prof. Dr. Nuray Eren','PC-30','Ağ','İnternete bağlanamıyorum','Orta'),
('2026-11-10 16:33:15','Öğrenci','Merve Şahin','PC-03','Ağ','İnternet çok yavaş','Orta'),
('2026-11-10 16:53:46','Öğrenci','Arda Güneş','PC-30','Ağ','Ağ bağlantısı yok','Orta'),
('2026-11-11 08:51:38','Öğrenci','Elif Demir','PC-21','Ağ','Ağ sürücüsüne erişemiyorum','Orta'),
('2026-11-11 09:55:38','Öğrenci','Tuna Erdem','PC-22','Diğer','Monitör görüntüsü titriyor','Düşük'),
('2026-11-11 10:06:55','Öğrenci','Büşra Güneş','PC-25','Klavye','Bazı tuşlar çalışmıyor','Orta'),
('2026-11-11 10:54:27','Öğrenci','Kaan Yılmaz','PC-18','Ağ','Mouse hiç çalışmıyor','Yüksek'),
('2026-11-11 13:25:00','Öğrenci','Furkan Koç','PC-30','Ağ','Hem internet yok hem de mouse tıklamıyor','Orta'),
('2026-11-11 14:14:44','Öğrenci','Oğuz Güneş','PC-21','Mouse','Mouse bazen donuyor','Orta'),
('2026-11-11 15:15:20','Öğrenci','Hande Demir','PC-21','Mouse','Mouse tekerleği çalışmıyor','Yüksek'),
('2026-11-11 16:35:07','Öğrenci','Elif Demir','PC-14','Yazılım','Ders yazılımı açılmıyor','Yüksek'),
('2026-11-11 17:43:36','Öğrenci','Selin Koç','PC-07','Mouse','Mouse bazen donuyor','Yüksek'),
('2026-11-12 10:45:29','Öğrenci','Selin Koç','PC-21','Mouse','İmleç takılıyor','Orta'),
('2026-11-12 10:45:32','Öğrenci','Sevgi Kurt','PC-03','Ağ','İnternete bağlanamıyorum','Düşük'),
('2026-11-12 12:49:27','Öğrenci','Ayşe Bulut','PC-12','Mouse','Mouse bazen donuyor',NULL),
('2026-11-12 14:54:39','Öğrenci','Can Kurt','PC-25','Klavye','Tuşlar yapışıyor',NULL),
('2026-11-13 08:34:05','Öğretim Elemanı','Doç. Dr. Mehmet Yurt','PC-18','Ağ','İnternete bağlanamıyorum',NULL),
('2026-11-13 14:34:39','Öğrenci','Merve Şahin','PC-07','Mouse','İmleç takılıyor','Yüksek'),
('2026-11-14 09:54:00','Öğrenci','Elif Acar','PC-07','Mouse','Mouse hiç çalışmıyor','Orta'),
('2026-11-14 12:37:41','Öğretim Elemanı','Doç. Dr. Mehmet Yurt','PC-30','Ağ','Ağ bağlantısı yok','Orta'),
('2026-11-14 12:58:55','Öğrenci','Merve Arslan','PC-18','Ağ','Hem internet yok hem de mouse tıklamıyor',NULL),
('2026-11-14 15:52:10','Öğrenci','Can Kurt','PC-25','Klavye','Mouse bazen donuyor','Orta'),
('2026-11-15 08:31:15','Öğretim Elemanı','Arş. Gör. Zeynep Hacı','PC-14','Yazılım','Ofis programı açılmıyor','Orta'),
('2026-11-15 08:35:09','Öğrenci','Ece Polat','PC-14','Yazılım','Program donuyor','Orta'),
('2026-11-15 11:17:47','Öğrenci','Ece Tekin','PC-07','Mouse','Mouse bazen donuyor','Orta'),
('2026-11-15 12:13:45','Öğrenci','Arda Güneş','PC-21','Mouse','Mouse bazen donuyor',NULL),
('2026-11-16 09:01:22','Öğretim Elemanı','Prof. Dr. Nuray Eren','PC-05','Mouse','İmleç takılıyor','Düşük'),
('2026-11-16 09:54:24','Öğrenci','Berk Tekin','PC-09','Klavye','Klavyede harfler yanlış çıkıyor',NULL),
('2026-11-16 10:22:52','Öğrenci','Can Güneş','PC-22','Diğer','Ekran bazen karardıyor','Orta'),
('2026-11-16 14:40:31','Öğrenci','Pınar Kurt','PC-27','Güncelleme','Bilgisayar güncelleme istiyor','Yüksek'),
('2026-11-16 15:03:28','Öğrenci','Arda Çelik','PC-27','Güncelleme','Bilgisayar güncelleme istiyor','Orta'),
('2026-11-16 15:22:34','Öğrenci','Gizem Acar','PC-27','Güncelleme','Bilgisayar güncelleme istiyor','Yüksek'),
('2026-11-16 17:07:06','Öğrenci','Merve Çelik','PC-22','Diğer','Ekran bazen karardıyor','Düşük'),
('2026-11-16 17:11:10','Öğrenci','Ece Tekin','PC-21','Mouse','Mouse bazen donuyor','Düşük'),
('2026-11-16 17:18:09','Öğrenci','Büşra Aksoy','PC-12','Mouse','Mouse hiç çalışmıyor','Orta'),
('2026-11-17 12:04:56','Öğrenci','Furkan Koç','PC-25','Klavye','Klavye yanıt vermiyor','Yüksek'),
('2026-11-17 16:01:19','Öğrenci','Onur Şahin','PC-18','Ağ','İnternet çok yavaş','Düşük'),
('2026-11-17 17:05:54','Öğrenci','Tuna Bulut','PC-18','Ağ','Ağ sürücüsüne erişemiyorum','Orta'),
('2026-11-18 08:31:13','Öğretim Elemanı','Prof. Dr. Nuray Eren','PC-30','Ağ','İnternete bağlanamıyorum','Orta'),
('2026-11-18 08:59:57','Öğrenci','Berk Tekin','PC-21','Mouse','İmleç takılıyor',NULL),
('2026-11-18 09:26:15','Öğrenci','Ayşe Erdem','PC-22','Diğer','Monitör görüntüsü titriyor','Orta'),
('2026-11-18 09:46:54','Öğrenci','Arda Çelik','PC-09','Klavye','Klavye yanıt vermiyor',NULL),
('2026-11-18 09:52:17','Öğrenci','Ece Polat','PC-14','Yazılım','Ders yazılımı açılmıyor','Orta'),
('2026-11-18 10:32:13','Öğrenci','Elif Bulut','PC-18','Ağ','İnternet çok yavaş','Yüksek'),
('2026-11-18 12:09:26','Öğrenci','Arda Tekin','PC-03','Ağ','İnternete bağlanamıyorum',NULL),
('2026-11-18 12:51:42','Öğrenci','Onur Demir','PC-12','Ağ','Ağ sürücüsüne erişemiyorum','Yüksek'),
('2026-11-18 13:05:47','Öğrenci','Pınar Kurt','PC-21','Mouse','Mouse hiç çalışmıyor','Yüksek'),
('2026-11-18 13:53:22','Öğretim Elemanı','Dr. Ayşe Karaca','PC-03','Yazılım','Python kurulu değil','Yüksek'),
('2026-11-18 15:50:08','Öğrenci','Furkan Acar','PC-07','Ağ','Ağ sürücüsüne erişemiyorum','Orta'),
('2026-11-18 16:55:24','Öğrenci','Sevgi Acar','PC-12','Ağ','Ağ sürücüsüne erişemiyorum','Orta'),
('2026-11-19 09:08:00','Öğrenci','Furkan Acar','PC-30','Ağ','İnternete bağlanamıyorum','Yüksek'),
('2026-11-19 09:29:43','Öğrenci','Elif Demir','PC-12','Ağ','Ağ bağlantısı yok','Yüksek'),
('2026-11-19 10:29:25','Öğretim Elemanı','Dr. Ayşe Karaca','PC-18','Ağ','İnternete bağlanamıyorum','Yüksek'),
('2026-11-19 11:22:29','Öğretim Elemanı','Arş. Gör. Zeynep Hacı','PC-25','Klavye','Bazı tuşlar çalışmıyor','Orta'),
('2026-11-19 13:14:34','Öğrenci','Kaan Yılmaz','PC-12','Ağ','İnternete bağlanamıyorum','Orta'),
('2026-11-19 14:46:27','Öğrenci','Ece Polat','PC-05','Mouse','Mouse tıklamıyor','Orta'),
('2026-11-19 16:37:34','Öğrenci','Selin Koç','PC-30','Ağ','İnternete bağlanamıyorum','Düşük'),
('2026-11-20 08:04:33','Öğrenci','Furkan Acar','PC-07','Ağ','Ağ sürücüsüne erişemiyorum',NULL),
('2026-11-20 08:52:26','Öğrenci','Furkan Koç','PC-03','Ağ','Wi-Fi/ağ simgesinde ünlem var',NULL),
('2026-11-20 14:02:08','Öğrenci','Sevgi Tekin','PC-09','Klavye','Mouse tekerleği çalışmıyor','Orta'),
('2026-11-20 14:52:30','Öğrenci','Onur Demir','PC-09','Güncelleme','Bilgisayar güncelleme istiyor','Orta'),
('2026-11-20 16:49:15','Öğrenci','Furkan Koç','PC-21','Ağ','Bağlantı sürekli kopuyor','Yüksek'),
('2026-11-21 08:55:45','Öğrenci','Can Güneş','PC-07','Ağ','Ağ sürücüsüne erişemiyorum','Orta'),
('2026-11-21 13:31:20','Öğrenci','Sevgi Acar','PC-12','Mouse','Mouse tıklamıyor','Orta'),
('2026-11-21 14:43:06','Öğrenci','Kaan Bulut','PC-03','Yazılım','Mouse tekerleği çalışmıyor',NULL),
('2026-11-21 15:05:56','Öğrenci','Furkan Koç','PC-05','Mouse','İmleç takılıyor',NULL),
('2026-11-21 15:34:01','Öğrenci','Tuna Erdem','PC-21','Mouse','Mouse tıklamıyor','Düşük'),
('2026-11-21 16:19:58','Öğrenci','Furkan Acar','PC-18','Ağ','Bağlantı sürekli kopuyor','Orta'),
('2026-11-21 17:21:44','Öğrenci','Büşra Aksoy','PC-21','Ağ','Wi-Fi/ağ simgesinde ünlem var','Orta'),
('2026-11-22 12:15:07','Öğrenci','Burak Acar','PC-25','Klavye','Klavye yanıt vermiyor','Orta'),
('2026-11-22 14:06:41','Öğrenci','Gizem Koç','PC-09','Klavye','Klavye yanıt vermiyor','Düşük'),
('2026-11-22 15:03:18','Öğrenci','Deniz Bulut','PC-07','Mouse','Mouse hiç çalışmıyor','Düşük'),
('2026-11-23 15:07:04','Öğrenci','Arda Güneş','PC-07','Mouse','Mouse bazen donuyor','Düşük'),
('2026-11-23 15:48:10','Öğrenci','Gizem Koç','PC-09','Güncelleme','Bilgisayar güncelleme istiyor','Orta'),
('2026-11-24 09:58:06','Öğrenci','Onur Demir','PC-27','Yazılım','Ders yazılımı açılmıyor','Yüksek'),
('2026-11-24 10:43:51','Öğrenci','Sevgi Kurt','PC-30','Ağ','Bağlantı sürekli kopuyor','Orta'),
('2026-11-24 11:19:40','Öğrenci','Merve Şahin','PC-07','Ağ','Ağ sürücüsüne erişemiyorum','Yüksek'),
('2026-11-24 11:25:15','Öğretim Elemanı','Doç. Dr. Mehmet Yurt','PC-09','Klavye','Mouse bazen donuyor','Orta'),
('2026-11-24 11:29:35','Öğrenci','Burak Acar','PC-30','Ağ','Ağ bağlantısı yok','Orta'),
('2026-11-24 12:22:55','Öğrenci','Onur Şahin','PC-30','Ağ','Ağ bağlantısı yok',NULL),
('2026-11-24 12:45:48','Öğrenci','Pınar Kurt','PC-12','Ağ','Ağ bağlantısı yok',NULL),
('2026-11-24 13:08:29','Öğrenci','Ece Tekin','PC-07','Ağ','Wi-Fi/ağ simgesinde ünlem var','Düşük'),
('2026-11-24 13:10:51','Öğrenci','Tuna Erdem','PC-27','Güncelleme','Güncelleme sürekli hata veriyor','Düşük'),
('2026-11-24 15:40:26','Öğrenci','Can Koç','PC-25','Klavye','Tuşlar yapışıyor','Yüksek'),
('2026-11-24 16:20:48','Öğrenci','Ece Arslan','PC-05','Mouse','Mouse hiç çalışmıyor','Düşük'),
('2026-11-25 16:43:34','Öğrenci','Ece Arslan','PC-25','Klavye','Tuşlar yapışıyor','Yüksek'),
('2026-11-25 17:26:30','Öğrenci','Burak Acar','PC-12','Mouse','Mouse tıklamıyor','Orta'),
('2026-11-26 09:26:56','Öğretim Elemanı','Prof. Dr. Nuray Eren','PC-03','Yazılım','Program donuyor','Orta'),
('2026-11-26 12:26:59','Öğrenci','Furkan Bulut','PC-21','Mouse','Mouse tekerleği çalışmıyor','Orta'),
('2026-11-26 15:08:35','Öğrenci','Can Koç','PC-07','Ağ','İnternet çok yavaş','Yüksek'),
('2026-11-26 15:37:20','Öğretim Elemanı','Prof. Dr. Nuray Eren','PC-03','Yazılım','Program donuyor','Orta'),
('2026-11-26 15:46:53','Öğrenci','Berk Tekin','PC-07','Ağ','Bağlantı sürekli kopuyor','Orta'),
('2026-11-27 08:07:49','Öğretim Elemanı','Prof. Dr. Nuray Eren','PC-25','Klavye','Tuşlar yapışıyor','Orta'),
('2026-11-27 11:35:37','Öğrenci','Gizem Acar','PC-27','Güncelleme','Bilgisayar güncelleme istiyor','Orta'),
('2026-11-27 14:25:00','Öğrenci','Büşra Güneş','PC-25','Klavye','Bazı tuşlar çalışmıyor','Düşük'),
('2026-11-27 15:00:23','Öğrenci','Sevgi Acar','PC-30','Ağ','İnternete bağlanamıyorum','Orta'),
('2026-11-27 16:55:31','Öğrenci','Pınar Şahin','PC-18','Ağ','Ağ bağlantısı yok','Orta');

-- ============ SORGULAR ============

-- 1) Toplam yanıt sayısı
SELECT COUNT(*) AS toplam_yanit FROM form_yanitlari;

-- 2) Bilgisayar başına yanıt sayısı (en çok bildirim alan üstte)
SELECT etiket_no, COUNT(*) AS yanit_sayisi
FROM form_yanitlari GROUP BY etiket_no ORDER BY yanit_sayisi DESC;

-- 3) Sorun türüne göre yanıt sayısı
SELECT sorun_turu, COUNT(*) AS yanit_sayisi
FROM form_yanitlari GROUP BY sorun_turu ORDER BY yanit_sayisi DESC;

-- 4) Bilgisayar x sorun türü matrisi
SELECT etiket_no,
       SUM(sorun_turu = 'Ağ')         AS ag,
       SUM(sorun_turu = 'Mouse')      AS mouse,
       SUM(sorun_turu = 'Klavye')     AS klavye,
       SUM(sorun_turu = 'Yazılım')    AS yazilim,
       SUM(sorun_turu = 'Güncelleme') AS guncelleme,
       SUM(sorun_turu = 'Diğer')      AS diger
FROM form_yanitlari GROUP BY etiket_no ORDER BY etiket_no;

-- 5) Yalnızca bir sorun türüne bakmak: PC-07 için Ağ bildirimleri
SELECT zaman_damgasi, ad_soyad, aciklama FROM form_yanitlari
WHERE etiket_no = 'PC-07' AND sorun_turu = 'Ağ' ORDER BY zaman_damgasi;

-- 6) En çok bildirim yapan kişiler
SELECT ad_soyad, COUNT(*) AS bildirim FROM form_yanitlari
GROUP BY ad_soyad ORDER BY bildirim DESC LIMIT 10;

-- 7) Hiç yanıt gelmeyen (sorunsuz görünen) bilgisayarlar
SELECT b.etiket_no FROM bilgisayarlar b
LEFT JOIN form_yanitlari f ON f.etiket_no = b.etiket_no
WHERE f.yanit_id IS NULL ORDER BY b.etiket_no;

-- 8) Veri kontrolü: açıklamada 'mouse' geçip türü Mouse olmayanlar
SELECT yanit_id, etiket_no, sorun_turu, aciklama FROM form_yanitlari
WHERE aciklama LIKE '%mouse%' AND sorun_turu <> 'Mouse';

-- 9) Veri kontrolü: birden fazla sorun yazılmış olanlar
SELECT yanit_id, etiket_no, sorun_turu, aciklama FROM form_yanitlari
WHERE aciklama LIKE '%hem%';

-- 10) 150 yanıt aslında kaç farklı sorun? (aynı bilgisayar + aynı tür tek sayılır)
SELECT COUNT(*) AS benzersiz_sorun FROM (SELECT DISTINCT etiket_no, sorun_turu FROM form_yanitlari) x;

-- 11) Haftalık yanıt sayısı
SELECT YEARWEEK(zaman_damgasi, 1) AS hafta, COUNT(*) AS yanit FROM form_yanitlari
GROUP BY hafta ORDER BY hafta;

-- 12) 15 ve üzeri yanıt alan bilgisayarlar (acil bakım adayı)
SELECT etiket_no, COUNT(*) AS yanit_sayisi FROM form_yanitlari
GROUP BY etiket_no HAVING COUNT(*) >= 15 ORDER BY yanit_sayisi DESC;
