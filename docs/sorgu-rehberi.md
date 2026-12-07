# Sorgu Rehberi

`sql/03_sorgular.sql` içindeki sorgular ve ne işe yaradıkları:

| # | Sorgu | Amaç | Kullanılan kavramlar |
|---|---|---|---|
| 1 | Bilgisayar başına mouse ve klavye | Etiket listesini tek satırda görmek | `LEFT JOIN`, `CASE`, `GROUP BY` |
| 2 | Arızalı donanımlar | Değiştirilecek donanımı bulmak | `VIEW`, `JOIN` |
| 3 | Bekleyen ticketlar | Önceliğe göre iş listesi | `ORDER BY FIELD` |
| 4 | Sorun türüne göre ticket | En yoğun sorun kategorisini görmek | `GROUP BY`, `COUNT` |
| 5 | Bildiren tipine göre ticket | Öğrenci / öğretim elemanı dağılımı | `GROUP BY` |
| 6 | Tekrar eden arızalar | Sık sorun veren bilgisayarlar | `HAVING` |
| 7 | Hiç ticket almayan bilgisayarlar | Sorunsuz cihazlar | `LEFT JOIN ... IS NULL` |
| 8 | Ortalama çözüm süresi | Hizmet hızını ölçmek | `AVG`, `DATEDIFF` |
| 9 | Aylık ticket sayısı | Zaman içindeki eğilim | `DATE_FORMAT` |
| 10 | Garantisi biten cihazlar | Bakım planlaması | `CURDATE()` |
| 11 | Windows 10 kalan cihazlar | Güncelleme adayları | `WHERE` |

`sql/04_ticket_islemleri.sql` ticketın yaşam döngüsünü (`INSERT` → `UPDATE` → `TRANSACTION`) gösterir.
