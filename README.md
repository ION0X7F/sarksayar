# Sark Sayar

Tek sayfalik, statik Sark Sayar uygulamasi.

## Dosya yapisi

```text
.
├── index.html
├── manifest.json
├── sw.js
├── assets/
│   ├── css/
│   │   └── styles.css
│   ├── js/
│   │   └── app.js
│   └── img/
│       ├── logo.png
│       ├── hedef-fav.png
│       └── fav-selam.png
└── backups/
    ├── hostinger-remote-source-*/
    ├── local-before-hostinger-sync-*/
    └── index.local-broken-backup.html
```

## Notlar

- `index.html`: Canli Hostinger surumunden alinan sayfa iskeleti, SEO meta etiketleri ve JSON-LD verileri.
- `assets/css/styles.css`: Canli surumden ayrilan tum gorsel stiller.
- `assets/js/app.js`: Canli surumden ayrilan hesaplama, kaydetme, PWA kurulum ve servis worker akisi.
- `manifest.json`: PWA uygulama bilgileri, yeni `assets/img/logo.png` yoluna gore guncellendi.
- `sw.js`: Yeni dosya yapisina gore cache ve guncelleme yonetimi.

Hostinger'a yuklenecek temiz paket icin `dist-hostinger/` veya `sark-sayar-hostinger.zip` yeniden olusturulabilir.