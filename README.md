<div align="center">

# luci-theme-hx21

**Brovi H173-386 tarzı iki seviyeli OpenWrt LuCI teması**

Üstte yatay bölüm menüsü, solda seçili bölümün alt sayfaları. Sade, light,
modem çağrısı içermeyen saf bir arayüz.

![License](https://img.shields.io/badge/license-Apache--2.0-6D9886)
![OpenWrt](https://img.shields.io/badge/OpenWrt-23.05%2B-212121)
![Theme](https://img.shields.io/badge/LuCI-theme-D9CAB3)

</div>

---

## İçindekiler

- [Genel bakış](#genel-bakış)
- [Özellikler](#özellikler)
- [Önizleme](#önizleme)
- [Gereksinimler](#gereksinimler)
- [Kurulum](#kurulum)
  - [GitHub'dan (derleme yok)](#github'dan-derleme-yok)
  - [OpenWrt paketi (.apk / .ipk)](#openwrt-paketi-apk--ipk)
- [Yapılandırma](#yapılandırma)
- [Özelleştirme ve derleme](#özelleştirme-ve-derleme)
- [Kaldırma](#kaldırma)
- [Uyumluluk](#uyumluluk)
- [Katkı ve lisans](#katkı-ve-lisans)

## Genel bakış

`luci-theme-hx21`, OpenWrt'nin LuCI arayüzüne Brovi/Zowee H173-386 5G CPE'nin web
panelini andıran **iki seviyeli bir gezinme** düzeni getirir: üstte ana bölümler
(Status · System · Network), altında ise seçili bölümün alt sayfaları solda bir
kenar menüde listelenir. Tema yalnızca görünümü değiştirir; LuCI'nin işlevlerine
dokunmaz ve **hiçbir modem/5G çağrısı yapmaz**.

> [eamonxg/luci-theme-shadcn](https://github.com/eamonxg/luci-theme-shadcn)
> (Apache-2.0) temel alınarak yeniden markalanmış ve yerleşimi değiştirilmiştir.
> Yapılan değişikliklerin tam listesi: [`SEKONIC.md`](SEKONIC.md).

## Özellikler

| | |
|---|---|
| **İki seviyeli gezinme** | Üstte yatay bölümler, solda alt sayfalar (Brovi düzeni) |
| **Komut paleti** | `⌘K` / `Ctrl+K` ile sayfalar arasında hızlı arama |
| **Renk paleti** | Ink `#212121` · Adaçayı `#6D9886` · Bej `#D9CAB3` · Kırık beyaz `#F6F6F6` |
| **Tipografi** | Montserrat (değişken font, pakete gömülü) |
| **İkonlar** | Lucide (currentColor, keskin) |
| **Tema** | Yalnızca light — karanlık mod yoktur |
| **Bağımsızlık** | Saf LuCI teması; modem/5G (h173) bağımlılığı yoktur |
| **Duyarlılık** | Masaüstü ve mobil; her iki menü de dar ekranda yatay kaydırılır |

## Önizleme

| Masaüstü | Mobil | Giriş |
|---|---|---|
| ![Masaüstü](docs/brovi-desktop.png) | ![Mobil](docs/brovi-mobile.png) | ![Giriş](docs/hx21-login.png) |

## Gereksinimler

| Bileşen | Sürüm |
|---|---|
| OpenWrt | 23.05 veya üzeri (ucode şablonları + LuCI JS API'leri) |
| Bağımlılık | `luci-base` |
| Tarayıcı | Chrome/Edge 111+, Safari 16.4+, Firefox 128+ (TailwindCSS v4) |

## Kurulum

### GitHub'dan (derleme yok)

En hızlı yöntem. Router'a SSH ile bağlanıp tek satırla kurun:

```sh
wget -qO- https://raw.githubusercontent.com/ulas/luci-theme-hx21/main/install.sh \
  | REPO=ulas/luci-theme-hx21 sh
```

Alternatif olarak depoyu klonlayıp router üzerinde çalıştırın:

```sh
REPO=ulas/luci-theme-hx21 sh install.sh
```

Betik tema dosyalarını indirir ve şuralara yerleştirir:

- `/www/luci-static/hx21/` — derlenmiş CSS, fontlar, ikonlar
- `/www/luci-static/resources/` — menü motoru (`menu-hx21.js`)
- `/usr/share/ucode/luci/template/themes/hx21/` — ucode şablonları

Ardından temayı etkinleştirir. Dilediğiniz zaman **LuCI → System → Design**
üzerinden başka bir temaya geçebilirsiniz.

### OpenWrt paketi (.apk / .ipk)

Cihazınızın sürümüne uygun OpenWrt SDK ile:

```sh
cp -r luci-theme-hx21 "$SDK/package/luci-theme-hx21"
cd "$SDK"
./scripts/feeds update -a && ./scripts/feeds install -a
make package/luci-theme-hx21/compile V=s
# Çıktı: bin/packages/<arch>/luci/luci-theme-hx21_*.apk (veya .ipk)
```

Cihaza kurulum (OpenWrt 24.10+/25.x, apk):

```sh
apk add --allow-untrusted luci-theme-hx21_*.apk
```

## Yapılandırma

Tema seçimi LuCI'nin standart ayarlarında tutulur:

```sh
uci set luci.main.mediaurlbase='/luci-static/hx21'
uci commit luci
```

Ya da arayüzden: **System → Design → hx21 → Save & Apply**.

## Özelleştirme ve derleme

Renk, yerleşim veya tipografiyi değiştirmek için kaynaktan derleyin:

```sh
cd .dev
pnpm install            # Node >= 22.12
pnpm build              # → htdocs/luci-static/hx21/
pnpm test
```

| Ne değişecek | Dosya |
|---|---|
| Renk paleti (token'lar) | `.dev/tokens/defaults.js` |
| Yerleşim / menü CSS'i | `.dev/src/media/_topbar.css` |
| Taban/tipografi | `.dev/src/media/_base.css` |
| Menü motoru (JS) | `.dev/src/resource/menu-hx21.js` |

Derleme sonrası `htdocs/luci-static/hx21/` içeriğini cihaza kopyalamak yeterlidir.

## Kaldırma

```sh
rm -rf /www/luci-static/hx21 /usr/share/ucode/luci/template/themes/hx21
uci delete luci.themes.HX21 2>/dev/null
uci set luci.main.mediaurlbase='/luci-static/bootstrap'   # varsayılan temaya dön
uci commit luci
/etc/init.d/rpcd restart; /etc/init.d/uhttpd restart
```

## Katkı ve lisans

Apache-2.0 ile lisanslanmıştır.

Temel alınan çalışma: [luci-theme-shadcn](https://github.com/eamonxg/luci-theme-shadcn)
(© eamonxg). Bu sürümdeki değişiklikler [`SEKONIC.md`](SEKONIC.md) içinde listelidir.
Tipografi [Montserrat](https://github.com/JulietaUla/Montserrat), ikonlar
[Lucide](https://github.com/lucide-icons/lucide), tasarım dili
[shadcn/ui](https://github.com/shadcn-ui/ui).
