# Fakülte Laboratuvarı Envanter ve Arıza (Ticket) Takip Projesi

Bir fakülte bilgisayar laboratuvarındaki **30 bilgisayarı** ve bunlara bağlı **mouse / klavye** donanımlarını etiketleyerek kayıt altına alan, öğrenci ve öğretim elemanlarından gelen **arıza taleplerini (ticket)** takip edip raporlayan küçük bir envanter sistemidir.

> **Not:** Bu depodaki bilgisayar, kişi ve ticket kayıtları **kurgusal örnek verilerdir**. Proje, Excel ve MySQL bilgilerimi uygulamak amacıyla hazırladığım **kişisel bir öğrenme projesidir**; gerçek bir kuruma ait değildir.

## Amaç
- Laboratuvardaki her bilgisayarı ve donanımı benzersiz bir etiketle kayıt altına almak
- Ağ sorunu, mouse/klavye arızası gibi talepleri ticket olarak açıp **Açık → İşlemde → Çözüldü** akışıyla izlemek
- Hangi bilgisayarın sık arıza verdiğini, hangi sorun türünün yoğun olduğunu raporlamak

## Kullanılan araçlar
- **Microsoft Excel:** veri girişi, açılır listeler, koşullu biçimlendirme, `COUNTIF`/`COUNTIFS`/`SUMPRODUCT` ile otomatik rapor
- **MySQL:** ilişkisel veri modeli, `JOIN`, `GROUP BY`, `HAVING`, `VIEW`, `TRANSACTION`

## Klasör yapısı
```
excel/   fakulte_lab_envanter_ticket.xlsx  form_yanitlari_ornek.xlsx
pc_etiketleri.pdf   (30 bilgisayar için yazdırılabilir etiket şablonu)
sql/     01_schema.sql  02_ornek_veri.sql  03_sorgular.sql  04_ticket_islemleri.sql  05_form_yanitlari.sql
docs/    veri-modeli.md  kullanim.md  sorgu-rehberi.md  veri-kalitesi.md  ogrenme-rehberi.md
```

## Hızlı başlangıç
**Excel:** `excel/` klasöründeki dosyayı açın. `Bilgisayarlar`, `Donanimlar`, `Ticketlar` sayfalarına veri girilir; `Rapor` sayfası otomatik güncellenir.

**MySQL:** MySQL Workbench veya komut satırında dosyaları sırayla çalıştırın:
```sql
SOURCE sql/01_schema.sql;
SOURCE sql/02_ornek_veri.sql;
SOURCE sql/03_sorgular.sql;
```
Ticket açma, işleme alma ve çözme örnekleri `04_ticket_islemleri.sql` içindedir.

## Talep toplama (tasarım)
Öğrenci ve öğretim elemanlarının arıza bildirmesi için Google Form tabanlı bir akış tasarladım: her bilgisayarın üstünde numarasını ve forma giden QR kodu içeren bir etiket bulunur; form cevapları tabloya düşer ve veri giren kişi bunları `Ticketlar` sayfasına aktarır. Etiket şablonu ve form soruları [docs/kullanim.md](docs/kullanim.md) içinde anlatılmıştır.

## Veri kalitesi kontrolleri
Gelen talepler Excel'e aktarılmadan önce kontrol edilir:
1. Bilgisayar etiketi geçerli mi (PC-01…PC-30)?
2. Sorun türü açıklamayla uyuşuyor mu?
3. Birden fazla sorun yazılmışsa her biri ayrı ticket olarak açılır (aynı bilgisayar etiketi, farklı sorun türü).
4. Aynı bilgisayarda aynı sorun için açık bir ticket varsa yenisi açılmaz, mevcut kayda not eklenir.
5. Listede olmayan sorunlar `Diğer` olarak kaydedilir; sık tekrar edenler için yeni bir sorun türü eklenir.

Excel'deki açılır listeler, geçersiz tür veya bilgisayar etiketi girilmesini engeller. Ayrıntı: [docs/veri-kalitesi.md](docs/veri-kalitesi.md).

## Veri modeli
Üç tablo: `bilgisayarlar` (30 kayıt), `donanimlar` (60 kayıt), `ticketlar`. Ayrıntı ve ER diyagramı için [docs/veri-modeli.md](docs/veri-modeli.md).

## Bu projede neler yaptım
- Envanter için etiketleme standardı belirledim (`PC-01`, `MOU-01`, `KLV-01`, `TKT-0001`)
- Excel'de açılır liste ve koşullu biçimlendirme ile hatalı girişi azalttım
- MySQL'de birincil/yabancı anahtarlarla ilişkili tablolar kurdum
- Arızalı donanım, bekleyen ticket, tekrar eden sorun ve ortalama çözüm süresi gibi raporlar için sorgular yazdım

## Geliştirme fikirleri
- Excel verisini CSV olarak MySQL'e aktaran bir Python betiği
- Ticket raporları için grafikler
- Birden fazla laboratuvar desteği
