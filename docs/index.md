# luci-theme-hx21 — Dokümantasyon

Brovi H173-386 tarzı **iki seviyeli** OpenWrt LuCI teması. Üstte yatay bölüm
menüsü, solda seçili bölümün alt-menüsü; Sekonic paleti, Montserrat, Lucide
ikonlar, yalnız light tema.

> Hızlı başlangıç için [Kurulum](installation.md) sayfasına geçin.

---

## İçindekiler

| # | Bölüm | Açıklama |
|---|-------|----------|
| 1 | [Kurulum](installation.md) | GitHub betiği, OpenWrt paketi (.apk/.ipk), elle kopyalama |
| 2 | [Yapılandırma ve Özelleştirme](customization.md) | Palet, font, yerleşim, gerçek-zamanlı grafik renkleri |
| 3 | [Geliştirme](development.md) | Kaynaktan derleme, proje yapısı, testler |
| 4 | [Yönetim ve Kaldırma](management.md) | Tema değiştirme, işlev kapatma, tam kaldırma, kurulum ayak izi |
| 5 | [Mimari ve Değişiklikler](internals.md) | İki seviyeli kabuk, temel temadan dosya bazında farklar |
| 6 | [Sürüm Geçmişi](changelog.md) | Sürümler ve öne çıkan değişiklikler |

---

## Bir bakışta

| Özellik | Değer |
|---------|-------|
| Yerleşim | İki seviyeli (üst yatay bölümler + sol alt-menü), Brovi H173-386 düzeni |
| Palet | Adaçayı `#6D9886`, bej `#D9CAB3`, kırık beyaz `#F6F6F6`, ink `#212121` |
| Font | Montserrat (variable) |
| İkonlar | Lucide |
| Tema modu | Yalnız light (dark yok) |
| Modem çağrısı | Yok — saf LuCI teması |
| Gerçek-zamanlı grafikler | Palete çekildi (kırmızı/turuncu/mavi/yeşil yerine adaçayı tonları) |
| Uyumluluk | OpenWrt 23.05+, modern tarayıcılar |
| Lisans | Apache-2.0 |
| Sürüm | 1.0.0-16 |

---

## Önizleme

![Masaüstü](brovi-desktop.png)
![Mobil](brovi-mobile.png)
![Giriş](hx21-login.png)

---

## Bağlantılar

- Depo: <https://github.com/ulas/luci-theme-hx21>
- Temel alınan tema: [eamonxg/luci-theme-shadcn](https://github.com/eamonxg/luci-theme-shadcn) (Apache-2.0)
- Üst dizin: [README](../README.md)
