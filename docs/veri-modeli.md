# Veri Modeli

## ER Diyagramı
```mermaid
erDiagram
    BILGISAYARLAR ||--o{ DONANIMLAR : "sahiptir"
    BILGISAYARLAR ||--o{ TICKETLAR : "hakkinda"
    DONANIMLAR   |o--o{ TICKETLAR : "ilgili"

    BILGISAYARLAR {
        varchar etiket_no PK
        varchar lab_adi
        varchar marka
        varchar model
        varchar isletim_sistemi
        int ram_gb
        date garanti_bitis
        enum durum
    }
    DONANIMLAR {
        varchar donanim_etiketi PK
        enum tur
        varchar etiket_no FK
        enum durum
    }
    TICKETLAR {
        int ticket_no PK
        date acilis_tarihi
        enum bildiren_tipi
        varchar etiket_no FK
        varchar donanim_etiketi FK
        enum sorun_turu
        enum oncelik
        enum durum
        date cozum_tarihi
    }
```

## Etiketleme standardı
| Varlık | Biçim | Örnek |
|---|---|---|
| Bilgisayar | `PC-<sıra>` | PC-07 |
| Mouse | `MOU-<sıra>` | MOU-07 |
| Klavye | `KLV-<sıra>` | KLV-07 |
| Ticket | `TKT-<no>` (Excel) / otomatik sayı (MySQL) | TKT-0003 |

Mouse ve klavye etiketindeki sıra numarası, bağlı olduğu bilgisayarla aynıdır.

## Durum değerleri
- Bilgisayar: Aktif, Arızalı, Bakımda, Hurda
- Donanım: Çalışıyor, Arızalı, Değiştirildi
- Ticket: Açık → İşlemde → Çözüldü
- Sorun türü: Ağ, Mouse, Klavye, Yazılım, Güncelleme, Diğer

## Tasarım kararları
- Bir bilgisayarın birden fazla donanımı ve ticketı olabilir (bire çok).
- Ticket her zaman bir bilgisayara bağlıdır; donanım etiketi yalnızca mouse/klavye gibi donanım sorunlarında doldurulur (boş olabilir).
- Çözüm süresi saklanmaz, `cozum_tarihi - acilis_tarihi` olarak hesaplanır.
