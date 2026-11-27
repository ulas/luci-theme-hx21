# luci-theme-hx21

Brovi H173-386 tarzı **iki seviyeli** OpenWrt LuCI teması: üstte yatay bölüm
menüsü + solda seçili bölümün alt-menüsü. Sekonic paleti (#6D9886 / #D9CAB3 /
krem) + **Montserrat** + **Lucide** ikonlar. **Yalnız light tema.**

> [eamonxg/luci-theme-shadcn](https://github.com/eamonxg/luci-theme-shadcn)
> (Apache-2.0) temel alınarak yeniden markalandı ve yerleşimi değiştirildi.
> Ayrıntılar: [`SEKONIC.md`](SEKONIC.md).

## Özellikler

- **İki seviyeli gezinme** (Brovi düzeni): üstte yatay bölümler, solda alt sayfalar.
- **⌘K komut paleti** ile hızlı sayfa arama.
- Sekonic mavi/krem paleti, Montserrat, Lucide ikonlar.
- Yalnız light; dark mod yok.
- Saf LuCI teması — **hiçbir modem/5G (h173) çağrısı yoktur.**
- Masaüstü + mobil (iki seviye de yatay kaydırılır).

## Önizleme

![Masaüstü](docs/brovi-desktop.png)
![Mobil](docs/brovi-mobile.png)
![Giriş](docs/hx21-login.png)

## Kurulum

### GitHub'dan (derleme yok — en kolay)

Router'a SSH ile bağlanın:

```sh
wget -qO- https://raw.githubusercontent.com/ulas/luci-theme-hx21/main/install.sh \
  | REPO=ulas/luci-theme-hx21 sh
```

veya repoyu klonlayıp router'da:

```sh
REPO=ulas/luci-theme-hx21 sh install.sh
```

Betik tema dosyalarını indirir, `/www/luci-static/hx21`, `/www/luci-static/resources`
ve `/usr/share/ucode/luci/template/themes/hx21` altına kopyalar, temayı etkinleştirir.
Başka temaya geçmek: **LuCI → System → Design**.

### OpenWrt paketi olarak (.apk / .ipk)

Cihazınızın sürümüne uygun OpenWrt SDK ile:

```sh
cp -r luci-theme-hx21 $SDK/package/luci-theme-hx21
cd $SDK
./scripts/feeds update -a && ./scripts/feeds install -a
make package/luci-theme-hx21/compile V=s
# çıktı: bin/packages/<arch>/luci/luci-theme-hx21_*.apk (veya .ipk)
# cihazda: apk add --allow-untrusted .../luci-theme-hx21_*.apk
```

## Kaynaktan derleme (renk/yerleşim değiştirmek için)

```sh
cd .dev
pnpm install            # Node >= 22.12
pnpm build              # → htdocs/luci-static/hx21/
pnpm test
```

- Palet: `.dev/tokens/defaults.js`
- Yerleşim/CSS: `.dev/src/media/_topbar.css`
- Menü motoru: `.dev/src/resource/menu-hx21.js`

## Uyumluluk

- OpenWrt **23.05+** (ucode şablonları + LuCI JS API'leri).
- Modern tarayıcılar (TailwindCSS v4): Chrome/Edge 111+, Safari 16.4+, Firefox 128+.

## Lisans

Apache-2.0. Temel alınan çalışma: luci-theme-shadcn, © eamonxg. Bu sürümdeki
değişiklikler `SEKONIC.md`'de listelidir.
