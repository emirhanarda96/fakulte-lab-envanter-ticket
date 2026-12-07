-- 04_ticket_islemleri.sql : ticket yaşam döngüsü
USE lab_envanter;

-- 1) Yeni ticket aç (örnek: öğrenci, PC-10 mouse sorunu)
INSERT INTO ticketlar (acilis_tarihi,bildiren_tipi,bildiren_adi,etiket_no,donanim_etiketi,sorun_turu,aciklama,oncelik)
VALUES (CURDATE(),'Öğrenci','Örnek Öğrenci','PC-10','MOU-10','Mouse','Mouse tıklamıyor','Orta');

-- Açılan ticket numarasını gör
SELECT LAST_INSERT_ID() AS yeni_ticket_no;

-- 2) Ticket'ı işleme al (ticket_no = 17 varsayımıyla; kendi numaranızı yazın)
UPDATE ticketlar SET durum = 'İşlemde', cozen = 'Teknisyen' WHERE ticket_no = 17;

-- Arızalı donanımı işaretle
UPDATE donanimlar SET durum = 'Arızalı' WHERE donanim_etiketi = 'MOU-10';

-- 3) Ticket'ı çöz ve donanım durumunu güncelle (tek işlem olarak)
START TRANSACTION;
  UPDATE ticketlar
     SET durum = 'Çözüldü', cozum_tarihi = CURDATE(), cozum_notu = 'Mouse yenisiyle değiştirildi'
   WHERE ticket_no = 17;
  UPDATE donanimlar SET durum = 'Değiştirildi' WHERE donanim_etiketi = 'MOU-10';
COMMIT;

-- 4) Kontrol
SELECT ticket_no, etiket_no, durum, cozum_tarihi, cozum_notu FROM ticketlar WHERE ticket_no = 17;
