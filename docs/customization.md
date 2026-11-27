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

## Dosya haritası

| Ne | Dosya |
|----|-------|
| Palet (çekirdek renkler) | `.dev/tokens/defaults.js` |
| Yerleşim / üst-sol menü CSS | `.dev/src/media/_topbar.css` |
| Menü motoru (JS) | `.dev/src/resource/menu-hx21.js` |
| Gerçek-zamanlı grafik renkleri | `.dev/src/media/_shared.css` |
| Font gömme | `.dev/src/media/inter.css` |
| Token üretimi | `.dev/scripts/gen-tokens.js` |

---

[◀ Kurulum](installation.md) · **Yapılandırma ve Özelleştirme** · [Geliştirme ▶](development.md)
