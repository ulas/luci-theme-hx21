<div align="center">

# luci-theme-hx21

**Brovi H173-386 tarzı iki seviyeli OpenWrt LuCI teması**

Üstte yatay bölüm menüsü · solda alt-menü · Sekonic paleti · Montserrat · Lucide

![OpenWrt](https://img.shields.io/badge/OpenWrt-23.05%2B-00B5E2)
![Lisans](https://img.shields.io/badge/license-Apache--2.0-blue)
![Tema](https://img.shields.io/badge/mod-light%20only-F6F6F6)
![Sürüm](https://img.shields.io/badge/version-1.0.0--16-6D9886)

</div>

---

## İçindekiler

- [Özellikler](#özellikler)
- [Önizleme](#önizleme)
- [Hızlı kurulum](#hızlı-kurulum)
- [Kaldırma](#kaldırma)
- [Dokümantasyon](#dokümantasyon)
- [Uyumluluk](#uyumluluk)
- [Lisans](#lisans)

---

## Özellikler

- **İki seviyeli gezinme** (Brovi düzeni): üstte yatay bölümler, solda alt sayfalar.
- **⌘K komut paleti** ile hızlı sayfa arama.
- **Sekonic paleti** (adaçayı `#6D9886` / bej `#D9CAB3` / kırık beyaz `#F6F6F6`),
  **Montserrat** font, **Lucide** ikonlar.
- **Yalnız light** tema; dark mod yok.
- **Saf LuCI teması** — hiçbir modem/5G (h173) çağrısı yoktur.
- **Baştan sona palet tutarlılığı**: butonlar, aktif başlıklar ve tüm metinler
  okunur palet tonlarında (WCAG AA); renkli zeminlerde kırık beyaz yazı.
- **Hafif SVG çizgi grafikleri** (h173dash tarzı): Status → Realtime Graphs (Load /
  Bandwidth / Wireless / Connections) üst üste binen dolu alanlar yerine ayrık tema
  renkli çizgi grafikleriyle gösterilir; harici kütüphane yok.
- **Palet uyumlu kanal analizi ve günlük konsolu**: SSID/zone renkleri palete
  boyanır; System Log konsolu kırık beyaz zemin + ink metin.
- Masaüstü + mobil (iki seviye de yatay kaydırılır).

---

## Önizleme

![Masaüstü](docs/brovi-desktop.png)
![Mobil](docs/brovi-mobile.png)
![Giriş](docs/hx21-login.png)

---

## Hızlı kurulum

Router'a SSH ile bağlanıp:

```sh
wget -qO- https://raw.githubusercontent.com/ulas/luci-theme-hx21/main/install.sh \
  | REPO=ulas/luci-theme-hx21 sh
```

Ardından **System → Design → HX21** ve tarayıcıda **Ctrl+Shift+R**.

## Kaldırma

Kurulumla aynı şekilde, tek satır:

```sh
wget -qO- https://raw.githubusercontent.com/ulas/luci-theme-hx21/main/uninstall.sh | sh
```

Betik aktif temayı geri alır, yalnız temaya ait dosyaları siler ve önbelleği
temizler. Ayrıntılar için [Yönetim ve Kaldırma](docs/management.md).

Diğer kurulum yöntemleri (OpenWrt paketi, elle kopyalama) için
[Kurulum](docs/installation.md) sayfasına bakın.

---

## Dokümantasyon

Tüm dokümantasyon [`docs/`](docs/index.md) altında, indeksli ve gezinilebilir:

| Bölüm | İçerik |
|-------|--------|
| [Dokümantasyon merkezi](docs/index.md) | Genel bakış ve indeks |
| [Kurulum](docs/installation.md) | GitHub betiği · OpenWrt paketi · elle kopyalama |
| [Yapılandırma ve Özelleştirme](docs/customization.md) | Palet · font · yerleşim · grafik renkleri |
| [Geliştirme](docs/development.md) | Kaynaktan derleme · proje yapısı · testler |
| [Yönetim ve Kaldırma](docs/management.md) | Tema değiştirme · işlev kapatma · tam kaldırma · ayak izi |
| [Mimari ve Değişiklikler](docs/internals.md) | İki seviyeli kabuk · temel temadan farklar |
| [Sürüm Geçmişi](docs/changelog.md) | Sürümler ve değişiklikler |

---

## Uyumluluk

- OpenWrt **23.05+** (ucode şablonları + LuCI JS API'leri).
- Modern tarayıcılar (TailwindCSS v4): Chrome/Edge 111+, Safari 16.4+, Firefox 128+.

---

## Lisans

Apache-2.0. Temel alınan çalışma:
[eamonxg/luci-theme-shadcn](https://github.com/eamonxg/luci-theme-shadcn), © eamonxg.
Bu sürümdeki değişiklikler [`SEKONIC.md`](SEKONIC.md) ve
[Mimari](docs/internals.md) sayfasında listelidir.
