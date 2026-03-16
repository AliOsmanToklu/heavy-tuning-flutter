# Heavy Tuning

Heavy Tuning, bir arac tuning dukkanina ozel gelistirilmis mini katalog ve siparis uygulamasidir.  
Bu proje, Flutter egitimi kapsaminda temel mobil uygulama gelistirme adimlarini gostermek icin hazirlanmistir.

Uygulama ile kullanicilar:
- urunleri listeleyebilir,
- urun detaylarini inceleyebilir,
- urunleri sepete ekleyebilir,
- basit bir siparis formu ile siparis olusturabilir.

Proje; widget yapisi, state guncelleme, sayfalar arasi gecis (Navigator), route argument kullanimi, model/repository duzeni ve form dogrulama gibi temel konulari sade bir sekilde bir araya getirir.

## Proje Ozeti
- Alan: Arac tuning urun katalogu
- Hedef: Egitim amacli, calisir bir mini e-ticaret simulasyonu
- Veri Yapisi: JSON simulasyonu + `fromJson` / `toJson`
- Mimari: `models`, `data`, `pages`, `widgets`, `core/theme`

## Temel Ozellikler
- Katalog ekrani (GridView)
- Arama ve kategori filtreleme
- One cikan urunler bolumu
- Urun detay sayfasi
- Sepet adedi ve urun miktari takibi
- Siparis sayfasi (teslimat bilgisi + odeme yontemi + onay)

## Resim Örnekleri

![alt text]({8CE9DE59-DCE6-4C40-A75C-85891CC7027C}.png)

![alt text]({82A195C4-0D8D-409C-8D2E-667AEC38C814}.png)

![alt text]({6EA01836-82C8-42A5-BFF8-33E61905FC37}.png)

![alt text]({57FA4D92-9B1D-40F7-99B6-68DE6B365A5A}.png)

## Kullanilan Flutter Surumu
- Flutter `3.41.4` (stable)
- Dart `3.11.1`

## Calistirma Adimlari
1. Repoyu klonlayin:
```bash
git clone <repo-url>
cd heavytuning
```
2. Bagimliliklari yukleyin:
```bash
flutter pub get
```
3. Uygulamayi calistirin:
```bash
flutter run
```

## Proje Yapisi
- `lib/main.dart`: Uygulama giris noktasi
- `lib/app.dart`: `MaterialApp`, tema ve route ayarlari
- `lib/models/`: Veri modelleri (`Product`, `CartItem`)
- `lib/data/`: Repository ve ornek JSON verileri
- `lib/pages/`: Ekranlar (katalog, detay, siparis)
- `lib/widgets/`: Tekrar kullanilabilir UI bilesenleri
- `lib/core/theme/`: Uygulama tema ayarlari
