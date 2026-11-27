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

- **Palet** (`.dev/tokens/defaults.js`): brand `#6D9886`, info/teal `#D9CAB3`,
  krem zemin `#F6F6F6`, koyu mürekkep metin. Gerisi `spec.js` ile türüyor.
- **Font**: Inter → **Montserrat** (`@fontsource-variable/montserrat`).
- **Yalnız light tema**: dark mod ve geçiş düğmesi kaldırıldı (`data-darkmode="false"` sabit).
- **Gerçek-zamanlı grafikler palete çekildi** (`.dev/src/media/_shared.css`):
  LuCI'nin `svg/{load,bandwidth,wireless,connections}.svg` kaynaklarındaki
  satır-içi kırmızı/turuncu/mavi/yeşil seriler `<polyline>` kimlikleriyle
  (`load01/05/15`, `rx/tx`, `rssi/noise`, `tcp/udp/other`) eşlenip `!important`
  ile palete çevrilir: adaçayı `#6D9886` (birincil), tan `#B39C76` (ikincil),
  koyu adaçayı `#5C8674` (üçüncül). Lejant alt-çizgileri de aynı palete alınır.
  LuCI kaynakları değiştirilmez; yarı-saydam dolgu korunur, güncellemelere dayanır.

## Saf LuCI teması — modem yok

Tema içinde **hiçbir 5G/modem (h173) çağrısı yoktur**; yalnız LuCI'nin kendi
`ui.menu` ağacını ve standart kabuğunu kullanır. Modem'e özel kozmetik patch de
kaldırıldı. Modem arayüzü (h173 dash) tamamen ayrıdır.

## Ne değişti (dosya bazında)

- `ucode/template/themes/hx21/header.ut` — üst bar + iki seviyeli gövde; dark
  pre-paint, sidebar cache replay ve tema düğmesi kaldırıldı; `data-darkmode="false"`.
- `ucode/template/themes/hx21/footer.ut` — `#app-body` kapanışı; no-reload
  router (`router-hx21`) artık yüklenmiyor (klasik tam sayfa gezinme).
- `.dev/src/resource/menu-hx21.js` — `renderTopMenu` (üst bölüm menüsü) +
  `renderSidebarNav` artık yalnız aktif bölümün alt-menüsünü basar; önbellek no-op.
- `.dev/src/resource/sidebar-hx21.js` — sadeleşti: dark toggle/masaüstü daraltma
  yok; yalnız (gerekirse) mobil çekmece.
- `.dev/src/media/_topbar.css` — üst bar + yatay menü + sol alt-menü yerleşimi.
- `.dev/tokens/defaults.js`, `.dev/src/media/inter.css`, `.dev/scripts/gen-tokens.js`
  — palet + Montserrat.

Denetimler: WCAG AA kontrast ✓, çalışma-zamanı renk fonksiyonu yok ✓, 23/23 test ✓.
Gerçek `menu-hx21.js` mock LuCI ağacında render edilip masaüstü + mobilde
görsel doğrulandı.

## Yeniden derleme

```sh
cd .dev
pnpm install                 # Node >=22.12
# palet: tokens/defaults.js  |  yerleşim: src/media/_topbar.css + src/resource/*.js
pnpm build                   # → htdocs/luci-static/hx21/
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
scp -r htdocs/luci-static/hx21         root@192.168.1.1:/www/luci-static/
scp    htdocs/luci-static/resources/*.js root@192.168.1.1:/www/luci-static/resources/
scp -r ucode/template/themes/hx21      root@192.168.1.1:/usr/share/ucode/luci/template/themes/
ssh root@192.168.1.1 "uci set luci.themes.HX21=/luci-static/hx21; \
  uci set luci.main.mediaurlbase=/luci-static/hx21; uci commit luci"
```
Ardından LuCI'de **System → Design**'dan "HX21" seçilir.
