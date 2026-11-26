# Sekonic sürümü — luci-theme-shadcn (Brovi yerleşimi)

[eamonxg/luci-theme-shadcn](https://github.com/eamonxg/luci-theme-shadcn)
(Apache-2.0) temasının, **Brovi H173-386 yerleşimine** ve Sekonic paletine
uyarlanmış hâli. shadcn'in bileşen kalitesi + **Lucide ikonlar** korunur.

## Yerleşim — Brovi H173-386 (iki seviyeli)

- **Üstte yatay bölüm menüsü** (`#topmenu`): LuCI'nin ilk seviye bölümleri
  (Durum, Sistem, Ağ, Hizmetler, VPN…) ikonlu yatay sekmeler. Aktif bölüm mavi.
- **Solda alt-menü** (`#sidebar`): yalnız **seçili bölümün** alt sayfaları.
- Sağ üstte **⌘K komut paleti** + durum göstergeleri + **çıkış**.
- Mobilde iki seviye de yatay kaydırılır (çekmece yok).
- Daha derin seviyeler LuCI'nin `#tabmenu` sekmelerinde.

> Dikey sidebar + accordion (shadcn'in varsayılanı) kaldırıldı.

## Renk + Font

- **Palet** (`.dev/tokens/defaults.js`): brand `#3368A0`, info/teal `#66A3BF`,
  krem zemin `#F2EFE7`, koyu mürekkep metin. Gerisi `spec.js` ile türüyor.
- **Font**: Inter → **Montserrat** (`@fontsource-variable/montserrat`).
- **Yalnız light tema**: dark mod ve geçiş düğmesi kaldırıldı (`data-darkmode="false"` sabit).

## Saf LuCI teması — modem yok

Tema içinde **hiçbir 5G/modem (h173) çağrısı yoktur**; yalnız LuCI'nin kendi
`ui.menu` ağacını ve standart kabuğunu kullanır. Modem'e özel kozmetik patch de
kaldırıldı. Modem arayüzü (h173 dash) tamamen ayrıdır.

## Ne değişti (dosya bazında)

- `ucode/template/themes/shadcn/header.ut` — üst bar + iki seviyeli gövde; dark
  pre-paint, sidebar cache replay ve tema düğmesi kaldırıldı; `data-darkmode="false"`.
- `ucode/template/themes/shadcn/footer.ut` — `#app-body` kapanışı; no-reload
  router (`router-shadcn`) artık yüklenmiyor (klasik tam sayfa gezinme).
- `.dev/src/resource/menu-shadcn.js` — `renderTopMenu` (üst bölüm menüsü) +
  `renderSidebarNav` artık yalnız aktif bölümün alt-menüsünü basar; önbellek no-op.
- `.dev/src/resource/sidebar-shadcn.js` — sadeleşti: dark toggle/masaüstü daraltma
  yok; yalnız (gerekirse) mobil çekmece.
- `.dev/src/media/_topbar.css` — üst bar + yatay menü + sol alt-menü yerleşimi.
- `.dev/tokens/defaults.js`, `.dev/src/media/inter.css`, `.dev/scripts/gen-tokens.js`
  — palet + Montserrat.

Denetimler: WCAG AA kontrast ✓, çalışma-zamanı renk fonksiyonu yok ✓, 23/23 test ✓.
Gerçek `menu-shadcn.js` mock LuCI ağacında render edilip masaüstü + mobilde
görsel doğrulandı.

## Yeniden derleme

```sh
cd .dev
pnpm install                 # Node >=22.12
# palet: tokens/defaults.js  |  yerleşim: src/media/_topbar.css + src/resource/*.js
pnpm build                   # → htdocs/luci-static/shadcn/
```

## Kurulum

### A) OpenWrt SDK + luci feed ile paket (kalıcı)
```sh
cp -r <bu-klasör> $SDK/package/luci-theme-shadcn
cd $SDK
./scripts/feeds update -a && ./scripts/feeds install -a
make package/luci-theme-shadcn/compile V=s
# cihazda: apk add --allow-untrusted .../luci-theme-shadcn_*.apk
```

### B) Derlemeden hızlı deneme (cihaza doğrudan kopyala)
```sh
scp -r htdocs/luci-static/shadcn         root@192.168.1.1:/www/luci-static/
scp    htdocs/luci-static/resources/*.js root@192.168.1.1:/www/luci-static/resources/
scp -r ucode/template/themes/shadcn      root@192.168.1.1:/usr/share/ucode/luci/template/themes/
ssh root@192.168.1.1 "uci set luci.themes.Shadcn=/luci-static/shadcn; \
  uci set luci.main.mediaurlbase=/luci-static/shadcn; uci commit luci"
```
Ardından LuCI'de **System → Design**'dan "Shadcn" seçilir.
