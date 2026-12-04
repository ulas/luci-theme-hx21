[◀ Geliştirme](development.md) · **Mimari ve Değişiklikler** · [Sürüm Geçmişi ▶](changelog.md)

---

# Mimari ve Değişiklikler

Bu tema, [eamonxg/luci-theme-shadcn](https://github.com/eamonxg/luci-theme-shadcn)
(Apache-2.0) temasının **Brovi H173-386 yerleşimine** ve Sekonic paletine
uyarlanmış hâlidir. shadcn'in bileşen kalitesi ve Lucide ikonları korunur;
dikey sidebar + accordion yerleşimi iki seviyeli yatay/dikey düzenle
değiştirilmiştir.

## İçindekiler

- [Yerleşim: iki seviyeli kabuk](#yerleşim-iki-seviyeli-kabuk)
- [Renk ve font](#renk-ve-font)
- [Saf LuCI teması — modem yok](#saf-luci-teması--modem-yok)
- [Gerçek-zamanlı grafik renklendirmesi](#gerçek-zamanlı-grafik-renklendirmesi)
- [Dosya bazında değişiklikler](#dosya-bazında-değişiklikler)
- [Denetim durumu](#denetim-durumu)

---

## Yerleşim: iki seviyeli kabuk

- **Üst yatay bölüm menüsü** (`#topmenu`): LuCI'nin ilk seviye bölümleri
  (Durum, Sistem, Ağ, Hizmetler, VPN…) ikonlu yatay sekmeler; aktif bölüm adaçayı.
- **Sol alt-menü** (`#sidebar`): yalnız seçili bölümün alt sayfaları.
- Sağ üstte **⌘K komut paleti** + durum göstergeleri + çıkış.
- Mobilde iki seviye de yatay kaydırılır (çekmece yok).
- Daha derin seviyeler LuCI'nin `#tabmenu` sekmelerinde kalır.

> shadcn'in varsayılan dikey sidebar + accordion yapısı kaldırılmıştır.

---

## Renk ve font

- **Palet** (`.dev/tokens/defaults.js`): adaçayı `#6D9886`, bej `#D9CAB3`,
  kırık beyaz zemin `#F6F6F6`, ink metin `#212121`. Gerisi `spec.js` ile türer.
- **Font**: Inter → **Montserrat** (`@fontsource-variable/montserrat`).
- **Yalnız light tema**: dark mod ve geçiş düğmesi kaldırıldı
  (`data-darkmode="false"` sabit).

---

## Saf LuCI teması — modem yok

Tema içinde **hiçbir 5G/modem (h173) çağrısı yoktur**; yalnız LuCI'nin kendi
`ui.menu` ağacını ve standart kabuğunu kullanır. Modem'e özel kozmetik patch'ler
de kaldırılmıştır. Modem arayüzü (h173 dash) tamamen ayrı bir projedir.

---

## Gerçek-zamanlı grafik renklendirmesi

LuCI'nin gerçek-zamanlı grafikleri (Load / Bandwidth / Wireless / Connections)
renkleri kendi SVG kaynaklarında (`/www/luci-static/resources/svg/*.svg`)
satır-içi `style` ile taşır. Her seri bir `<polyline>` olup benzersiz bir
kimliğe sahiptir. Tema, LuCI kaynaklarını değiştirmeden
`.dev/src/media/_shared.css` içinde bu kimlikleri palete eşler:

| Seri kimlikleri | Palet | Rol |
|-----------------|-------|-----|
| `load01`, `rx`, `rssi`, `tcp` | `#6D9886` | Birincil |
| `load05`, `tx`, `udp` | `#B39C76` | İkincil |
| `load15`, `noise`, `other` | `#5C8674` | Üçüncül |

`!important` satır-içi stili cascade'de yendiği için renkler LuCI
güncellemelerine dayanır; `fill-opacity` korunur; lejant alt-çizgileri de
(`strong[style*="…"]`) aynı palete alınır.

---

## Dosya bazında değişiklikler

| Dosya | Değişiklik |
|-------|-----------|
| `ucode/template/themes/hx21/header.ut` | Üst bar + iki seviyeli gövde; dark pre-paint, sidebar cache replay ve tema düğmesi kaldırıldı; `data-darkmode="false"`. Marka bağlantısı LuCI'ye (`admin/status/overview`). |
| `ucode/template/themes/hx21/footer.ut` | `#app-body` kapanışı; no-reload router (`router-hx21`) yüklenmez (klasik tam sayfa gezinme). |
| `.dev/src/resource/menu-hx21.js` | `renderTopMenu` + `renderSidebarNav` yalnız aktif bölümün alt-menüsünü basar; önbellek no-op. `initPaletteRecolor()` türetilmiş renkleri (zone kartları, kanal analizi, seriler) render sonrası DOM'da palete boyar (MutationObserver ile tekrar). |
| `.dev/src/resource/sidebar-hx21.js` | Sadeleşti: dark toggle / masaüstü daraltma yok; yalnız (gerekirse) mobil çekmece. |
| `.dev/src/media/_topbar.css` | Üst bar + yatay menü + sol alt-menü yerleşimi; menü yazı boyutları. |
| `.dev/src/media/_shared.css` | Gerçek-zamanlı grafiklerin palete eşlenmesi. |
| `.dev/tokens/defaults.js`, `.dev/src/media/inter.css`, `.dev/scripts/gen-tokens.js` | Palet + Montserrat. |

---

## Denetim durumu

- WCAG AA kontrast ✓
- Çalışma-zamanı renk fonksiyonu yok ✓ (`pnpm check:colors`)
- Birim testleri ✓ (`pnpm test`)
- Gerçek `menu-hx21.js` mock LuCI ağacında render edilip masaüstü + mobilde
  görsel doğrulandı.
- Grafik renklendirmesi gerçek LuCI SVG'leri + derlenmiş CSS ile render edilip
  doğrulandı.

---

[◀ Geliştirme](development.md) · **Mimari ve Değişiklikler** · [Sürüm Geçmişi ▶](changelog.md)
