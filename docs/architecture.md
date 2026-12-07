# GeoClean Sistem Mimarisi ve Veri Akışı

## 1. Yaşam Döngüsü ve Durum Geçişleri

Her kirlilik bildirimi oluşturulduğu andan arşivlenene kadar üç temel aşamadan geçer:

```mermaid
graph LR
  A[Kirlilik Bildirimi] -->|Konum + Fotoğraf| B(Active Status)
  B -->|Temizlik Fotoğrafı Yüklendi| C(Cleaned Status)
  C -->|7 Gün Sayaç Başlar| D{Süre Doldu mu?}
  D -->|Evet| E[Archived Status]
  D -->|Hayır| C