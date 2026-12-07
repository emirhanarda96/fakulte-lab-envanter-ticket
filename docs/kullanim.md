# Kullanım Kılavuzu

## 1. İlk kurulum (envanter girişi)
1. `Bilgisayarlar` sayfasına laboratuvardaki her bilgisayarı tek tek girin (`PC-01`...`PC-30`).
2. `Donanimlar` sayfasına her bilgisayarın mouse ve klavyesini etiketiyle girin.
3. Sarı hücreler doldurulacak alanlardır; durum ve tür alanları açılır listeden seçilir.

## 2. Ticket akışı
1. **Talep gelir:** öğrenci veya öğretim elemanı sorunu bildirir (ör. "PC-21 mouse çalışmıyor").
2. **Ticket açılır:** `Ticketlar` sayfasına yeni satır eklenir. Durum = `Açık`.
3. **Donanım işaretlenir:** donanım sorunuysa `Donanimlar` sayfasında ilgili etiketin durumu `Arızalı` yapılır.
4. **İşleme alınır:** Durum = `İşlemde`, `Çözen` alanı doldurulur.
5. **Çözülür:** Durum = `Çözüldü`, `Çözüm Tarihi` ve `Çözüm Notu` yazılır. Donanım değiştirildiyse durumu `Değiştirildi` yapılır.

## 3. Raporlama
- `Rapor` sayfası otomatik güncellenir (formüllerle).
- `Bilgisayarlar` sayfasındaki `Ticket Sayısı` sütunundan en sık arıza veren cihazlar sıralanabilir.
- MySQL'de aynı raporlar için `sql/03_sorgular.sql` kullanılır.

## 4. Excel'den MySQL'e veri aktarımı (isteğe bağlı)
Excel sayfalarını CSV olarak kaydedip MySQL Workbench'in *Table Data Import Wizard* aracıyla içeri aktarabilirsiniz. Önce `bilgisayarlar`, sonra `donanimlar`, en son `ticketlar` tablosu yüklenmelidir (yabancı anahtar sırası).

## 5. Talep formu (Google Form) önerisi
| # | Soru | Tür | Zorunlu | Seçenekler |
|---|---|---|---|---|
| 1 | Kimsiniz? | Çoktan seçmeli | Evet | Öğrenci, Öğretim Elemanı |
| 2 | Adınız soyadınız | Kısa yanıt | Evet | |
| 3 | Bilgisayar numarası | Açılır liste | Evet | PC-01 … PC-30 |
| 4 | Sorun türü | Çoktan seçmeli | Evet | Ağ, Mouse, Klavye, Yazılım, Güncelleme, Diğer |
| 5 | Sorunu kısaca anlatın | Paragraf | Evet | |
| 6 | Aciliyet | Çoktan seçmeli | Hayır | Düşük, Orta, Yüksek |

Form açıklaması: "Birden fazla sorun varsa her biri için ayrı form doldurun." Formun QR kodu her bilgisayarın etiketine yapıştırılır (`pc_etiketleri.pdf`).
