-- 01_schema.sql : veritabanı ve tablolar
CREATE DATABASE IF NOT EXISTS lab_envanter CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci;
USE lab_envanter;

CREATE TABLE IF NOT EXISTS bilgisayarlar (
  etiket_no       VARCHAR(10) PRIMARY KEY,
  lab_adi         VARCHAR(40) NOT NULL,
  sira_no         INT,
  marka           VARCHAR(30),
  model           VARCHAR(40),
  isletim_sistemi VARCHAR(30),
  ram_gb          INT,
  alim_tarihi     DATE,
  garanti_bitis   DATE,
  durum           ENUM('Aktif','Arızalı','Bakımda','Hurda') NOT NULL DEFAULT 'Aktif'
);

CREATE TABLE IF NOT EXISTS donanimlar (
  donanim_etiketi VARCHAR(12) PRIMARY KEY,
  tur             ENUM('Mouse','Klavye','Monitör') NOT NULL,
  etiket_no       VARCHAR(10) NOT NULL,
  marka           VARCHAR(30),
  durum           ENUM('Çalışıyor','Arızalı','Değiştirildi') NOT NULL DEFAULT 'Çalışıyor',
  FOREIGN KEY (etiket_no) REFERENCES bilgisayarlar(etiket_no)
);

CREATE TABLE IF NOT EXISTS ticketlar (
  ticket_no       INT AUTO_INCREMENT PRIMARY KEY,
  acilis_tarihi   DATE NOT NULL,
  bildiren_tipi   ENUM('Öğrenci','Öğretim Elemanı') NOT NULL,
  bildiren_adi    VARCHAR(60),
  etiket_no       VARCHAR(10) NOT NULL,
  donanim_etiketi VARCHAR(12) NULL,
  sorun_turu      ENUM('Ağ','Mouse','Klavye','Yazılım','Güncelleme','Diğer') NOT NULL,
  aciklama        VARCHAR(200),
  oncelik         ENUM('Düşük','Orta','Yüksek') NOT NULL DEFAULT 'Orta',
  durum           ENUM('Açık','İşlemde','Çözüldü') NOT NULL DEFAULT 'Açık',
  cozen           VARCHAR(40) NULL,
  cozum_tarihi    DATE NULL,
  cozum_notu      VARCHAR(200) NULL,
  FOREIGN KEY (etiket_no) REFERENCES bilgisayarlar(etiket_no),
  FOREIGN KEY (donanim_etiketi) REFERENCES donanimlar(donanim_etiketi)
);

-- Sık kullanılan raporlar için görünümler
CREATE OR REPLACE VIEW v_bekleyen_ticketlar AS
SELECT t.ticket_no, t.acilis_tarihi, t.bildiren_tipi, t.etiket_no, t.sorun_turu, t.aciklama, t.oncelik, t.durum
FROM ticketlar t WHERE t.durum <> 'Çözüldü';

CREATE OR REPLACE VIEW v_arizali_donanim AS
SELECT d.donanim_etiketi, d.tur, d.etiket_no, b.durum AS bilgisayar_durumu
FROM donanimlar d JOIN bilgisayarlar b ON b.etiket_no = d.etiket_no
WHERE d.durum = 'Arızalı';
