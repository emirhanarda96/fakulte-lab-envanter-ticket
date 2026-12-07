-- 03_sorgular.sql : raporlama sorguları
USE lab_envanter;

-- 1) Her bilgisayarın mouse ve klavye etiketi (tek satırda)
SELECT b.etiket_no,
       MAX(CASE WHEN d.tur = 'Mouse'  THEN d.donanim_etiketi END) AS mouse,
       MAX(CASE WHEN d.tur = 'Klavye' THEN d.donanim_etiketi END) AS klavye
FROM bilgisayarlar b
LEFT JOIN donanimlar d ON d.etiket_no = b.etiket_no
GROUP BY b.etiket_no
ORDER BY b.etiket_no;

-- 2) Arızalı donanımlar ve bağlı oldukları bilgisayar
SELECT * FROM v_arizali_donanim;

-- 3) Çözüm bekleyen ticketlar (önceliğe göre)
SELECT * FROM v_bekleyen_ticketlar
ORDER BY FIELD(oncelik,'Yüksek','Orta','Düşük'), acilis_tarihi;

-- 4) Sorun türüne göre ticket sayısı
SELECT sorun_turu, COUNT(*) AS ticket_sayisi
FROM ticketlar GROUP BY sorun_turu ORDER BY ticket_sayisi DESC;

-- 5) Bildiren tipine göre ticket sayısı (öğrenci / öğretim elemanı)
SELECT bildiren_tipi, COUNT(*) AS ticket_sayisi
FROM ticketlar GROUP BY bildiren_tipi;

-- 6) Birden fazla ticket alan bilgisayarlar (tekrarlayan sorun adayı)
SELECT etiket_no, COUNT(*) AS ticket_sayisi
FROM ticketlar GROUP BY etiket_no HAVING COUNT(*) >= 2
ORDER BY ticket_sayisi DESC;

-- 7) Hiç ticket almayan bilgisayarlar
SELECT b.etiket_no
FROM bilgisayarlar b LEFT JOIN ticketlar t ON t.etiket_no = b.etiket_no
WHERE t.ticket_no IS NULL ORDER BY b.etiket_no;

-- 8) Sorun türüne göre ortalama çözüm süresi (gün)
SELECT sorun_turu, ROUND(AVG(DATEDIFF(cozum_tarihi, acilis_tarihi)),1) AS ort_cozum_gun
FROM ticketlar WHERE durum = 'Çözüldü' GROUP BY sorun_turu;

-- 9) Aylık ticket sayısı
SELECT DATE_FORMAT(acilis_tarihi,'%Y-%m') AS ay, COUNT(*) AS ticket_sayisi
FROM ticketlar GROUP BY ay ORDER BY ay;

-- 10) Garantisi bitmiş bilgisayarlar
SELECT etiket_no, garanti_bitis FROM bilgisayarlar WHERE garanti_bitis < CURDATE() ORDER BY etiket_no;

-- 11) Windows 10 kalan bilgisayarlar (güncelleme adayı)
SELECT etiket_no, isletim_sistemi FROM bilgisayarlar WHERE isletim_sistemi = 'Windows 10';
