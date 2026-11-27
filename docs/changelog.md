[◀ Mimari](internals.md) · **Sürüm Geçmişi** · [Dokümantasyon ▶](index.md)

---

# Sürüm Geçmişi

Biçim [Keep a Changelog](https://keepachangelog.com/) esinli;
sürümleme `PKG_VERSION-PKG_RELEASE`.

## 1.0.0-2

### Değişti
- **Gerçek-zamanlı grafikler palete çekildi.** Status → Realtime Graphs
  (Load / Bandwidth / Wireless / Connections) LuCI'nin varsayılan
  kırmızı/turuncu/mavi/yeşil renkleri yerine Sekonic tonlarında çizilir
  (`#6D9886` / `#B39C76` / `#5C8674`). Lejant alt-çizgileri de aynı palete alındı.
  LuCI SVG kaynakları değiştirilmedi; `_shared.css` içinde `<polyline>`
  kimlikleriyle `!important` eşlemesi yapıldı.
- Üst ve sol menü yazı boyutları yeniden dengelendi.
- Marka (router adı) bağlantısı LuCI genel bakışına yönlendirildi.

### Doküman
- Profesyonel, indeksli dokümantasyon seti eklendi (`docs/`).

## 1.0.0-1

### Eklendi
- İlk sürüm: Brovi H173-386 tarzı iki seviyeli LuCI teması.
- Sekonic paleti (`#6D9886` / `#D9CAB3` / `#F6F6F6` / `#212121`), Montserrat, Lucide.
- ⌘K komut paleti, yalnız light tema, saf LuCI (modem çağrısı yok).
- Masaüstü + mobil iki seviyeli gezinme.

---

[◀ Mimari](internals.md) · **Sürüm Geçmişi** · [Dokümantasyon ▶](index.md)
