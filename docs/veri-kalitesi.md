# Veri Kalitesi Kontrolleri

Form veya sözlü bildirimle gelen talepler, `Ticketlar` sayfasına girilmeden önce aşağıdaki gibi kontrol edilir.

## Senaryolar
| Durum | Yapılacak |
|---|---|
| Bir talepte birden fazla sorun var (ör. ağ + mouse) | Her sorun için ayrı ticket aç; bilgisayar etiketi aynı, sorun türü farklı |
| Seçilen sorun türü açıklamayla uyuşmuyor | Açıklamaya göre sorun türünü düzelt |
| Sorun listede yok | `Diğer` olarak kaydet, açıklamayı koru |
| Aynı "Diğer" sorunu tekrar tekrar geliyor | Yeni sorun türü ekle (Excel listesi, form seçenekleri, MySQL `sorun_turu`) |
| Aynı bilgisayarda aynı sorun için açık ticket var | Yeni ticket açma; mevcut kayda not ekle |
| Bilgisayar etiketi geçersiz | Bildirene sor veya düzelt; Excel listesi geçersiz etikete izin vermez |

## Yeni sorun türü ekleme adımları
1. Excel: `Ticketlar` sayfası, Sorun Türü sütunu için veri doğrulama listesine yeni türü ekle; `Rapor` sayfasına satır ekle.
2. Form: Sorun türü sorusuna yeni seçeneği ekle.
3. MySQL: `ALTER TABLE ticketlar MODIFY sorun_turu ENUM('Ağ','Mouse','Klavye','Yazılım','Güncelleme','Diğer','Monitör') NOT NULL;`
