# SPEC.md - Final Projesi Spesifikasyonu

BLP211 Mobil Programlama - Final Projesi

| | |
|---|---|
| Ad Soyad | Elif Gündoğdu |
| Öğrenci No | 25380101025 |
| Uygulamanın adı | AbonelikRadarı |
| Sürüm | 1.0 |
| Tarih | 07.12.2026 |

## 1. Uygulamanın özeti

AbonelikRadarı, öğrencilerin dijital yayın platformu, müzik, bulut depolama veya spor salonu gibi düzenli ödemelerini tek ekranda takip etmesini sağlayan bir uygulamadır. Kullanıcı her aboneliğin aylık ücretini ve ödeme gününü kaydeder, aboneliği duraklattığında aylık toplam gider otomatik olarak güncellenir. Böylece unutulan abonelikler yüzünden para kaybedilmez ve aylık sabit gider tek bakışta görülür.

## 2. Kapsam

### 2.1 Zorunlu özellikler

1. Ana ekranda yalnızca aktif aboneliklerin aylık toplam tutarı ve tüm aboneliklerin listesi görünür.
2. Yeni abonelik eklenir (platform adı, aylık ücret, 1-31 arası ödeme günü).
3. Bir aboneliğe dokunulunca seçilen aboneliğin bilgileriyle detay sayfası açılır.
4. Detay sayfasında aylık ücret güncellenir ve abonelik "Aktif" veya "Duraklatıldı" yapılır; listeye dönülünce aylık toplam yeniden hesaplanmış olur.
5. Eklenen abonelikler ve yapılan değişiklikler uygulama kapatılıp açıldığında kaybolmaz.

### 2.2 Vakit kalırsa

- Aboneliği silme
- Aylık toplamın yanında yıllık toplam maliyet gösterimi

### 2.3 Kapsam dışı

- Kullanıcı girişi ve hesap yok.
- Ödeme günü bildirimi ve hatırlatma yok.
- Banka veya kart bağlantısı yok; tüm bilgiler elle girilir.
- İnternetten fiyat çekme veya dış servis (API) kullanımı yok.
- Döviz çevirisi yok; tüm tutarlar TL olarak girilir.

## 3. Ekranlar ve akış

| Ekran | Üzerinde ne var? | Buradan nereye gidilir? |
|---|---|---|
| Abonelik listesi | Aylık aktif toplam kartı, abonelik satırları (ad, ücret, durum), "Abonelik ekle" düğmesi | Abonelik ekle, Abonelik detayı |
| Abonelik ekle | Platform adı, aylık ücret, ödeme günü kutuları; "Kaydet" düğmesi | Kaydedince listeye döner |
| Abonelik detayı | Aboneliğin bilgileri, ücret kutusu, Aktif/Duraklatıldı anahtarı, "Güncelle" düğmesi | Güncelleyince veya geri okuyla listeye döner |

Akış: Liste → Abonelik ekle → Liste; Liste → Detay (seçilen aboneliğin bilgileri gönderilir) → Liste (güncel bilgi geri döner)

## 4. Kullanıcı senaryoları

1. Kullanıcı uygulamayı ilk kez açar; liste boştur, aylık toplam "0.00 TL" ve "Henüz abonelik eklemedin" yazısı görünür.
2. Kullanıcı "Abonelik ekle"ye dokunur, ad, ücret ve ödeme gününü yazıp kaydeder; abonelik listede "Aktif" etiketiyle görünür ve aylık toplam artar.
3. Kullanıcı platform adını boş bırakıp kaydetmeye çalışır; abonelik eklenmez ve "Platform adı boş olamaz" uyarısı görünür.
4. Kullanıcı ödeme gününe 31'den büyük veya 1'den küçük bir sayı yazar; abonelik eklenmez ve "Ödeme günü 1 ile 31 arasında olmalıdır" uyarısı görünür.
5. Kullanıcı ücret alanına 0, negatif sayı veya sayı olmayan bir değer yazar; abonelik eklenmez ve "Ücret 0'dan büyük bir sayı olmalıdır" uyarısı görünür.
6. Kullanıcı bir aboneliğe dokunur; adı, ücreti, ödeme günü ve durumu detay sayfasında görünür.
7. Kullanıcı detayda aboneliği "Duraklatıldı" yapıp günceller; listede abonelik "Duraklatıldı" etiketiyle görünür ve aylık toplamdan düşer.
8. Kullanıcı uygulamayı kapatıp yeniden açar; eklediği abonelikler, ücretler ve durumlar aynen durur.

## 5. Veri

| Bilgi | Alanları |
|---|---|
| Abonelik | ad, aylık ücret, ödeme günü, aktif mi |

Veri nerede durur? Cihazda kalıcı; çünkü abonelik takibi aylarca sürer ve uygulama kapanınca veri silinmemelidir.

## 6. Kısıtlar ve kurallar

- Flutter ile yazılacak; Android emülatör ve gerçek telefonda çalışacak.
- Kullanılacak ek paketler: yalnızca shared_preferences (abonelikleri cihazda kalıcı saklamak için).
- Bu belgede yazmayan özellik eklenmeyecek.
- Değişken ve sınıf adları Türkçe olacak, Türkçe karakter kullanılmayacak.
- Aylık toplam yalnızca "Aktif" aboneliklerin ücretlerinin toplamıdır; "Duraklatıldı" olanlar toplama girmez.
- Tutarlar iki ondalık basamakla ve "TL" ile gösterilecek (örnek: 60.00 TL).
- Ücret girerken ondalık ayırıcı olarak nokta veya virgül kabul edilecek.
- Yeni eklenen abonelik "Aktif" olarak başlayacak.

## 7. Kabul ölçütleri

| No | Özellik | Adım | Beklenen sonuç |
|---|---|---|---|
| K1 | Abonelik ekleme ve toplam | Listede "Abonelik ekle"ye dokun; ad "Müzik", ücret "60", gün "15" yaz; "Kaydet"e dokun | Listeye dönülür; satırda "Müzik - 60.00 TL - Aktif" görünür ve üstteki aylık toplam "60.00 TL" olur |
| K2 | Ödeme günü denetimi | "Abonelik ekle"de ad "Dizi", ücret "100", gün "35" yazıp "Kaydet"e dokun | Sayfa kapanmaz; "Ödeme günü 1 ile 31 arasında olmalıdır" uyarısı görünür |
| K3 | Ücret ve ad denetimi | "Abonelik ekle"de adı boş bırak, ardından ücrete "-5" yazıp "Kaydet"e dokun | Sayfa kapanmaz; "Platform adı boş olamaz" ve "Ücret 0'dan büyük bir sayı olmalıdır" uyarıları görünür |
| K4 | Detay açma | Listede "Müzik" satırına dokun | Detay açılır; başlıkta "Müzik", altında "60.00 TL", ödeme günü "15" ve durum "Aktif" yazar |
| K5 | Duraklatma ve toplam düşüşü | "Müzik" detayında anahtarı "Duraklatıldı" yapıp "Güncelle"ye dokun | Listede "Müzik" satırı "Duraklatıldı" etiketiyle görünür ve aylık toplam "0.00 TL" olur |
| K6 | Ücret güncelleme | "Müzik" detayında ücreti "75" yap, aboneliği "Aktif" yapıp "Güncelle"ye dokun | Listede satır "Müzik - 75.00 TL - Aktif" olur ve aylık toplam "75.00 TL" görünür |
| K7 | Kalıcılık | Uygulamayı tamamen kapat ve yeniden aç | "Müzik" satırı, "75.00 TL" ücreti ve aylık toplam aynen durur |

## 8. Açık sorular ve varsayımlar

- Aynı adla iki abonelik eklenebileceğini varsaydım.
- Liste sırası: şimdilik eklenme sırası.
- Ödeme günü ayın 29, 30 veya 31'inden önce biten aylarda ne olacağı bu sürümde hesaba katılmıyor; yalnızca 1-31 arası sayı olarak saklanıyor.

## 9. Değişiklik günlüğü

| Sürüm | Tarih | Ne değişti? | Neden? |
|---|---|---|---|
| 1.0 | 07.12.2026 | İlk sürüm | - |
