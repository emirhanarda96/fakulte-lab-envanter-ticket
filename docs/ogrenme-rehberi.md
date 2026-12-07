# Öğrenme Rehberi: Form Yanıtlarıyla Filtreleme ve Sorgulama

Örnek veri: `excel/form_yanitlari_ornek.xlsx` (150 yanıt, 50 kişi, 12 sorunlu bilgisayar; tümü kurgusaldır).

## Önemli fikir: 150 yanıt ≠ 150 sorun
Aynı arızayı birçok kişi bildirir. PC-07'nin ağ sorununu 10 kişi yazabilir; bu **1 sorun, 10 bildirim**dir. Önce bildirimleri say, sonra benzersiz sorunları (bilgisayar + sorun türü) ticket'a çevir.

## A. Excel'de (Form Yanıtları sayfası)
| Görev | Nasıl yapılır |
|---|---|
| Sadece PC-07'yi göster | Başlık satırındaki filtre oku → Bilgisayar numarası → yalnızca PC-07'yi işaretle |
| PC-07 ve sadece Ağ sorunları | Aynı filtreye ek olarak Sorun türü sütununda Ağ'ı seç |
| En yeni bildirimler üstte | Zaman damgası filtresi → Yeniden eskiye sırala |
| "mouse" geçen açıklamalar | Açıklama sütunu filtresi → Metin filtresi → İçerir → mouse |
| Hangi bilgisayar kaç bildirim aldı | Ekle → PivotTable: Satırlar = Bilgisayar numarası, Değerler = Say |
| Bilgisayar x sorun türü tablosu | PivotTable: Satırlar = Bilgisayar, Sütunlar = Sorun türü, Değerler = Say |
| Formülle sayım | `=COUNTIF('Form Yanıtları'!D:D;"PC-07")` ve `=COUNTIFS(D:D;"PC-07";E:E;"Ağ")` (Türkçe Excel'de ayraç `;`) |
| Kaç farklı kişi bildirdi | `Özet` sayfasındaki formüle bak |

## B. Veri kontrolü (Cevap Anahtarı'na bakmadan bulmayı dene)
1. Sorun türü Ağ görünüp açıklamada "mouse" geçen satırları filtreyle bul → tür uyuşmazlığı.
2. Açıklamada "hem ... hem de" geçen satırları bul → birden fazla sorun, ayrı ticket gerekir.
3. Bulduklarını `Cevap Anahtarı` sayfasıyla karşılaştır (8 uyuşmazlık, 5 çoklu sorun).

## C. MySQL'de
1. `sql/01_schema.sql` ve `sql/02_ornek_veri.sql` çalıştırılmış olmalı (bilgisayarlar tablosu gerekli).
2. `sql/05_form_yanitlari.sql` dosyasını çalıştır: tabloyu oluşturur, 150 satırı yükler, sonra sorguları sıralar.
3. Sorguları tek tek çalıştırıp Excel sonuçlarıyla karşılaştır. Aynı sayıları görmelisin (örneğin PC-07 = 22 bildirim).

| Sorgu | Excel karşılığı |
|---|---|
| 2: bilgisayar başına yanıt | PivotTable (satır = bilgisayar) |
| 4: bilgisayar x tür matrisi | PivotTable (satır + sütun) veya `Özet` sayfası |
| 5: PC-07 ve Ağ | İki sütunlu filtre |
| 8: tür uyuşmazlığı | Açıklama içerir "mouse" + tür ≠ Mouse |
| 10: benzersiz sorun sayısı | Yinelenenleri kaldır (Bilgisayar + Tür sütunları) |

## D. Excel mi, Google Sheets mi?
Google Forms yalnızca veriyi toplar; cevaplar Google Sheets'e düşer. Sheets'te de filtre, pivot ve `COUNTIF` aynı şekilde çalışır. Excel'i (veya Sheets'i) şunlar için kullanırız: envanter (bilgisayar ve donanım listesi), ticket durumunu elle güncellemek ve rapor. İş ilanlarında Excel bilgisi sık istendiği için becerini Excel'de göstermek avantajlıdır.
