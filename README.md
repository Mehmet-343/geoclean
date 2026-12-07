<div align="center">
  <h1>GeoClean</h1>
  <p><strong>Konum Tabanlı Çevre Kirliliği Bildirim ve Temizlik Doğrulama Platformu</strong></p>

  <p>
    <img src="https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge" alt="Status" />
    <img src="https://img.shields.io/badge/Platform-Flutter%20%26%20Mobile-blue?style=for-the-badge" alt="Platform" />
    <img src="https://img.shields.io/badge/License-All%20Rights%20Reserved-red?style=for-the-badge" alt="License" />
  </p>
</div>

---

## Proje Hakkında

**GeoClean**, bireylerin ve gönüllü toplulukların çevre kirliliği noktalarını harita üzerinde işaretlemesini, temizlenen alanların fotoğraflarla doğrulanmasını ve süreç takibinin otomatikleştirilmesini sağlayan konum tabanlı bir çevre yönetimi uygulamasıdır.

> **Not:** Bu depo, projenin mimari yapısını, kullanıcı akışlarını ve temel algoritmik yaklaşımlarını incelemek amacıyla oluşturulmuş **dokümantasyon ve örnek kod vitrinidir**. Projenin tam kaynak kodları ticari ve fikri mülkiyet hakları kapsamında kapalı tutulmaktadır.

---

## Temel Özellikler

* **İnteraktif Harita Bildirimi:** Kullanıcıların kirli alanları konum koordinatları ve durum açıklamasıyla harita üzerinde işaretlemesi.
* **Fotoğraflı Temizlik Doğrulama:** Temizlenen bölgelerin öncesi/sonrası görselleriyle doğrulanarak durumunun güncellenmesi.
* **7 Günlük Otomatik Arşivleme:** Doğrulanan temizlik kayıtlarının harita kirliliğini önlemek amacıyla 7 gün sonunda otomatik olarak arşivlenmesi.
* **Modern Arayüz Deneyimi:** Doğa temalı animasyonlu giriş kartı ve kullanıcı dostu harita etkileşimi.

---

## Sistem Mimarisi ve Dokümantasyon (`/docs`)

Detaylı veri tabanı şeması, durum geçiş diyagramı ve güvenlik yaklaşımları **[docs/architecture.md](docs/architecture.md)** dosyasında yer almaktadır.

---

## Örnek Kod Modülleri (`/examples`)

Uygulamanın temel yazılım mimarisini ve veri akışını incelemek için izole edilmiş modüller `examples/` dizininde sunulmuştur:

* **`1_report_model.dart`**: Kirlilik bildirimlerinin yaşam döngüsü (`active` → `cleaned` → `archived`) ve veri modeli.
* **`2_geo_distance_filter.dart`**: Haversine formülü ile kullanıcının çevresindeki kirlilik noktalarını yarıçap bazlı filtreleme algoritması.
* **`3_cleanup_verification.dart`**: Fotoğraflı temizlik doğrulama ve 7 gün sonunda otomatik arşivleme iş mantığı.
* **`4_map_marker_builder.dart`**: Bildirim statüsüne göre harita katmanında dinamik renk ve etiket üreten pin yapılandırıcısı.

---

## Ekran Görüntüleri

| Giriş Ekranı | Harita ve Doğrulama Akışı |
| :---: | :---: |
| ![Giriş Ekranı](assets/login-preview.jpeg) | ![Harita Ekranı](assets/map-dashboard.jpeg) |

---

## İletişim & Portfolyo

Proje detayları, iş birlikleri veya canlı demo talepleri için:
* **Web:** [suhaakyel.tech](https://suhaakyel.tech) 
* **GitHub:** [@Mehmet-343](https://github.com/Mehmet-343)