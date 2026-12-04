[◀ Kurulum](installation.md) · **Yapılandırma ve Özelleştirme** · [Geliştirme ▶](development.md)

---

# Yapılandırma ve Özelleştirme

Tüm özelleştirmeler `.dev/` altında yapılır ve `pnpm build` ile
`htdocs/luci-static/hx21/` içine derlenir. Derleme adımları için
[Geliştirme](development.md) sayfasına bakın.

## İçindekiler

- [Renk paleti](#renk-paleti)
- [Font](#font)
- [Yerleşim](#yerleşim)
- [Gerçek-zamanlı grafik renkleri](#gerçek-zamanlı-grafik-renkleri)
- [Dosya haritası](#dosya-haritası)

---

## Renk paleti

Palet tek kaynaktan türetilir: `.dev/tokens/defaults.js`. Değerler oklch olarak
tanımlıdır; karşılıkları:

| Rol | Hex | Açıklama |
|-----|-----|----------|
| Zemin | `#F6F6F6` | Kırık beyaz |
| Metin (ink) | `#212121` | Koyu mürekkep |
| Marka (brand) | `#6D9886` | Adaçayı — aktif sekme, butonlar |
| İkincil yüzey | `#D9CAB3` | Bej |
| Buton üstü metin | `#212121` | Adaçayı üstünde ink (AA 4.97:1) |

> Palette'te kırmızı yoktur; `danger` rolü bile ink'e eşlenir. Diğer tonlar
> `.dev/scripts/gen-tokens.js` + `spec.js` ile bu çekirdek renklerden türer.

Değiştirmek için `defaults.js` içindeki çekirdek değerleri düzenleyip yeniden
derleyin. Kontrast denetimi: `pnpm check:contrast` (WCAG AA hedefler).

---

## Font

Inter yerine **Montserrat** (variable) kullanılır
(`@fontsource-variable/montserrat`, `.dev/src/media/inter.css` üzerinden gömülü).
Üst ve sol menü yazı boyutu `.dev/src/media/_topbar.css` içindeki
`.topmenu-item` ve `.sidebar-sub-link` kurallarıyla ayarlanır.

---

## Yerleşim

İki seviyeli Brovi düzeni:

- **Üst yatay bölüm menüsü** — LuCI'nin ilk seviye bölümleri (Durum, Sistem, Ağ…).
- **Sol alt-menü** — yalnız seçili bölümün alt sayfaları.
- Sağ üstte **⌘K komut paleti**, durum göstergeleri ve çıkış.

Yerleşim CSS'i `.dev/src/media/_topbar.css`, menü motoru
`.dev/src/resource/menu-hx21.js` içindedir. Ayrıntılı mimari için
[İç yapı](internals.md).

---

## Gerçek-zamanlı grafik renkleri

**Status → Realtime Graphs** altındaki grafikler (Load, Bandwidth, Wireless,
Connections) LuCI'nin kendi SVG kaynaklarından çizilir
(`/www/luci-static/resources/svg/{load,bandwidth,wireless,connections}.svg`).
Bu kaynaklar renkleri satır-içi `style` ile taşır: kırmızı, turuncu, amber,
mavi, yeşil.

Tema bu kaynakları **değiştirmez**; bunun yerine `.dev/src/media/_shared.css`
içinde her serinin `<polyline>` kimliğini palete eşler ve `!important` ile
geçersiz kılar. CSS cascade'inde `!important` satır-içi stili yendiği için bu
yöntem LuCI güncellemelerine dayanır ve yarı-saydam dolgu (`fill-opacity`)
korunur.

| Seri kimlikleri | Palet rengi | Rol |
|-----------------|-------------|-----|
| `load01`, `rx`, `rssi`, `tcp` | `#6D9886` adaçayı | Birincil |
| `load05`, `tx`, `udp` | `#B39C76` tan/bej | İkincil |
| `load15`, `noise`, `other` | `#5C8674` koyu adaçayı | Üçüncül |

Grafiğin altındaki açıklama (legend) alt-çizgileri de aynı palete alınır
(`strong[style*="#f00"]` vb.).

Özelleştirmek için `_shared.css` içindeki üç kural bloğundaki hex değerlerini
değiştirip yeniden derleyin.

---

## Türetilmiş renkler (arayüz kartları, kanal analizi, seriler)

LuCI bazı renkleri bir ada göre **türetir**: Network → Interfaces kart başlıkları
(firewall zone rengi), Status → Channel Analysis'teki SSID alanları ve bazı
istatistik serileri. Varsayılan algoritma tam renk spektrumundan rastgele tonlar
seçer (lan yeşil, wan kırmızı, SSID'ler mor/yeşil/kırmızı…).

Tema, her sayfada yüklenen `menu-hx21.js` içindeki `initPaletteRecolor()` ile
bu yüzeyleri **render edildikten sonra DOM üzerinde** yeniden boyar. Her ayrı
kaynak rengi, karşılaşma sırasına göre bir sonraki palet tonuna atanır
(çarpışmasız, 8 renge kadar; aynı kaynak renk her zaman aynı tonu alır). Kanal
analizi gibi her 3 sn'de bir yeniden çizilen yüzeyler bir `MutationObserver` ile
tekrar boyanır; nötr renkler (siyah ızgara, `#eee` etiketler) korunur. Kullanılan
sekiz ton:

```
#185A44  #D8C09D  #518F77  #7B5E2E  #8DBAA7  #AF946A  #35745D  #94784C
```

Tonlar toprak paleti içinde kalmakla birlikte **belirgin ayrışacak** sırada
seçilir: soğuk (adaçayı, hue 167) ve sıcak (tan, hue 78) dönüşümlü, açıklık geniş
yayılmış — böylece grafiklerde örtüşen/komşu seriler net ayırt edilir. Aynı ayrık
üçlü (koyu yeşil / tan / açık adaçayı) gerçek-zamanlı grafiklerde de kullanılır
(`_shared.css`).

Bu yöntem fonksiyon yaması yerine DOM üzerinde çalıştığı için zamanlama yarışı
yoktur ve LuCI güncellemelerine dayanır. Tonları/sayısını değiştirmek için
`menu-hx21.js` içindeki `initPaletteRecolor()` metodundaki `PALETTE` dizisini
düzenleyin.

### Günlük konsolu

Status → System Log konsolu palet yüzeyine çevrildi: **kırık beyaz zemin
(`#F6F6F6`) + ink metin**. Renkler `terminal` tokenlarından gelir (`.dev/tokens/spec.js`:
`terminal_bg`, `terminal_foreground`, `terminal_hover`). Şiddet vurguları bej
üzerinde okunur kalsın diye `.dev/src/media/components/_syslog.css` içinde koyu
palet tonlarına alınır (notice/info koyu adaçayı, warn koyu amber/tan, err ink +
hafif bant).

---

## Renkli zeminli metinler (butonlar, başlıklar)

Parlak adaçayı `#6D9886` metin taşıyacak kadar koyu değildir (siyah ~3.9:1,
beyaz ~3.1:1 — ikisi de WCAG AA altı). Bu yüzden **dolu renkli her yüzey** (dolu
butonlar, login butonu, okunmamış rozeti, aktif bağlantı başlığı) tek bir
`primary_strong` (koyu adaçayı) token'ını kırık beyaz metinle kullanır (AA
~4.8:1). Parlak `#6D9886` yalnız aksan/kenar/halka için kalır.

**Tek kontrol noktası:** `.dev/tokens/defaults.js`'teki palet + `.dev/tokens/spec.js`'teki
`primary_strong`. Tüm renkli butonlar/başlıklar bunu `bg-primary-strong text-background`
ile kullanır (`_button.css`, `_card.css`, `login.css`, `_layout.css`). Tonu
değiştirmek için yalnız `primary_strong` değerini düzenleyip yeniden derleyin.

---

## Realtime grafikleri (OpenWrt orijinal — paletle boyanmış)

Status → Realtime Graphs sayfalarında (Load/Bandwidth/Wireless/Connections) OpenWrt'nin
**orijinal grafikleri olduğu gibi** kullanılır (en hızlı yükleme, ekstra modül yok);
yalnızca renkleri tema paletine çevrilir. Her seri kimliğiyle (`#load01/#load05/#load15`,
`#rx/#tx`, `#rssi/#noise/#rate`, `#tcp/#udp/#other`) `.dev/src/media/_shared.css`
içinde palet tonuna eşlenir (koyu yeşil `#185A44` / tan `#AF946A` / açık adaçayı
`#8DBAA7`). Üst üste binen dolu alanlar karışmasın diye dolgu opaklığı düşürülür
(`fill-opacity:0.14`) ve çizgi kalınlaştırılır (`stroke-width:1.8`), böylece her seri
net ayrık renkli bir çizgiyle ayırt edilir. Kanal analizi SVG'sinin türetilmiş
(derive_color) renkleri ise `menu-hx21.js` → `initPaletteRecolor()` tarafından DOM
üzerinde palete çevrilir ve siyah gradyan örtüsü kaldırılır.

---

## Dosya haritası

| Ne | Dosya |
|----|-------|
| Palet (çekirdek renkler) | `.dev/tokens/defaults.js` |
| Yerleşim / üst-sol menü CSS | `.dev/src/media/_topbar.css` |
| Menü motoru (JS) | `.dev/src/resource/menu-hx21.js` |
| Türetilmiş renkler (kart/kanal/seri) | `.dev/src/resource/menu-hx21.js` → `initPaletteRecolor()` |
| Gerçek-zamanlı grafik renkleri | `.dev/src/media/_shared.css` |
| Font gömme | `.dev/src/media/inter.css` |
| Token üretimi | `.dev/scripts/gen-tokens.js` |

---

[◀ Kurulum](installation.md) · **Yapılandırma ve Özelleştirme** · [Geliştirme ▶](development.md)
