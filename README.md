<div align="center">
  <h1>GeoClean</h1>
  <p><strong>Konum Tabanlı Çevre Kirliliği Bildirim ve Temizlik Doğrulama Platformu</strong></p>

  <p>
    <img src="https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge" alt="Status" />
    <img src="https://img.shields.io/badge/Architecture-Map--Based-blue?style=for-the-badge" alt="Architecture" />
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
* **Modern Arayüz Deneyimi:** Doğal temalı animasyonlu giriş ekranı ve kullanıcı dostu harita etkileşimi.

---

## Sistem Mimarisi ve Çalışma Akışı

1. **Bildirim Oluşturma:** Kullanıcı konumu seçer, kirlilik görselini yükler ve kayıt `active` (aktif kirlilik) statüsüyle haritaya eklenir.
2. **Temizlik & Doğrulama:** Alan temizlendiğinde doğrulama fotoğrafı yüklenir; kayıt `cleaned` (temizlendi) statüsüne geçer.
3. **Zamanlanmış Arşivleme:** Sistem, `cleaned` statüsüne geçiş tarihini baz alarak 7 gününü dolduran kayıtları ana haritadan kaldırıp arşive taşır.

---

## Örnek Kod Yaklaşımları (`/examples`)

Uygulamanın çekirdek mantığını göstermek amacıyla izole edilmiş örnek yapılar `examples/` dizininde yer almaktadır:

* **`auto_archive_logic.js`**: Temizlenmiş kayıtların zaman damgası kontrolüyle 7 gün sonunda arşivlenme mantığı.
* **`map_marker_sample.dart`**: Konum verilerinin harita katmanında durum bazlı (aktif / temizlenmiş) pinlenme yapısı.

---

## Ekran Görüntüleri

| Giriş Ekranı | Harita ve Doğrulama Akışı |
| :---: | :---: |
| ![Giriş Ekranı](assets/login-preview.png) | ![Harita Ekranı](assets/map-dashboard.png) |

---

## İletişim & Portfolyo

Proje detayları, iş birlikleri veya canlı demo talepleri için:
* **Web:** [suhaakyel.tech](https://suhaakyel.tech) | [suhaakyel.com.tr](https://suhaakyel.com.tr)
* **GitHub:** [@Mehmet-343](https://github.com/Mehmet-343)