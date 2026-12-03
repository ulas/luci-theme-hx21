[◀ Dokümantasyon](index.md) · **Yönetim ve Kaldırma** · [Kurulum ▶](installation.md)

---

# Yönetim ve Kaldırma

Temayı değiştirme, tek tek işlevleri kapatma ve tamamen kaldırma.

## İçindekiler

- [Tema değiştirme / başka temaya geçiş](#tema-değiştirme--başka-temaya-geçiş)
- [Realtime ApexCharts grafiklerini kapatma](#realtime-apexcharts-grafiklerini-kapatma)
- [Tam kaldırma](#tam-kaldırma)
- [Kurulum ayak izi (hangi dosya nerede)](#kurulum-ayak-izi-hangi-dosya-nerede)
- [İşlev → dosya referansı](#işlev--dosya-referansı)

---

## Tema değiştirme / başka temaya geçiş

Temayı **silmeden** başka bir temaya geçmek yeterince güvenlidir; dosyalar yerinde kalır.

**LuCI arayüzünden:** **System → Design** → listeden başka bir tema seçin (ör.
`bootstrap`) → **Save**.

**Komut satırından:**

```sh
uci set luci.main.mediaurlbase=/luci-static/bootstrap
uci commit luci
```

Geri dönmek için aynı komutta `/luci-static/hx21` kullanın. Değişiklikten sonra
tarayıcıda **Ctrl+Shift+R**.

> Kurulu temalar `/www/luci-static/` altındaki klasörlerdir; `uci show luci` çıktısında
> `luci.themes.*` olarak listelenir.

---

## Realtime ApexCharts grafiklerini kapatma

Temayı koruyup yalnız realtime grafiklerini LuCI'nin yerel (SVG) grafiklerine
döndürmek isterseniz, iki dosyayı kaldırmanız yeterli:

```sh
rm -f /www/luci-static/hx21/apexcharts.min.js \
      /www/luci-static/resources/realtime-apex.js
```

Konsolda zararsız bir "modül bulunamadı" uyarısını da önlemek için `footer.ut`'tan
ilgili satırı kaldırabilirsiniz (isteğe bağlı):

```sh
sed -i '/realtime-apex/d' /usr/share/ucode/luci/template/themes/hx21/footer.ut
```

Ardından **Ctrl+Shift+R**. Kanal analizi ve diğer renk düzenlemeleri `menu-hx21.js`
içinde olduğundan bundan etkilenmez.

---

## Tam kaldırma

### Kaldırma betiği (önerilen)

Kurulumla **aynı şekilde**, tek satır — router'a SSH ile bağlanıp:

```sh
wget -qO- https://raw.githubusercontent.com/ulas/luci-theme-hx21/main/uninstall.sh | sh
```

Betik aktif temayı geri alır, yalnız temaya ait dosyaları siler ve LuCI
önbelleğini temizler. Yerel kopyadan da çalıştırabilirsiniz (`sh uninstall.sh`).
Sonra tarayıcıda **Ctrl+Shift+R**.

### Elle kaldırma

Betik kullanmak istemezseniz: önce başka bir temaya geçin (yukarıdaki komut),
**sonra** dosyaları silin:

```sh
# 1) Varsayılan temaya dön
uci set luci.main.mediaurlbase=/luci-static/bootstrap
uci -q delete luci.themes.HX21
uci commit luci

# 2) Tema dosyalarını sil
rm -rf /www/luci-static/hx21
rm -f  /www/luci-static/resources/menu-hx21.js \
       /www/luci-static/resources/sidebar-hx21.js \
       /www/luci-static/resources/router-hx21.js \
       /www/luci-static/resources/realtime-apex.js
rm -rf /usr/share/ucode/luci/template/themes/hx21
rm -f  /etc/uci-defaults/30_luci-theme-hx21
```

> **Not:** `/www/luci-static/resources/` klasörünü **tümüyle silmeyin** — orada
> LuCI'nin kendi paylaşılan dosyaları da vardır. Yalnız yukarıda adı geçen
> `*-hx21.js` ve `realtime-apex.js` dosyalarını silin.

Paket olarak (apk/ipk) kurduysanız kaldırma tek komuttur:

```sh
apk del luci-theme-hx21        # veya: opkg remove luci-theme-hx21
```

Kaldırmadan sonra **Ctrl+Shift+R**.

---

## Kurulum ayak izi (hangi dosya nerede)

| Konum | İçerik |
|-------|--------|
| `/www/luci-static/hx21/` | CSS (`main.css`, `login.css`), Montserrat fontları, ikonlar, görseller, `apexcharts.min.js`, `patches/` |
| `/www/luci-static/resources/menu-hx21.js` | İki seviyeli menü + türetilmiş renklerin palete boyanması |
| `/www/luci-static/resources/sidebar-hx21.js` | Sol menü / mobil çekmece |
| `/www/luci-static/resources/router-hx21.js` | (varsa) gezinme yardımcıları |
| `/www/luci-static/resources/realtime-apex.js` | Realtime grafiklerini ApexCharts çizgi grafiğine çevirir |
| `/usr/share/ucode/luci/template/themes/hx21/` | `header.ut`, `footer.ut` (tema kabuğu) |
| `/etc/uci-defaults/30_luci-theme-hx21` | İlk kurulumda temayı etkinleştiren tek seferlik betik (çalışınca kendini siler) |
| uci: `luci.themes.HX21`, `luci.main.mediaurlbase` | Tema kaydı ve aktif tema |

---

## İşlev → dosya referansı

| İşlev | Kaynak dosya (depoda) |
|-------|------------------------|
| Renk paleti | `.dev/tokens/defaults.js`, `.dev/tokens/spec.js` |
| Renkli zeminli buton/başlık tonu | `spec.js` → `primary_strong` |
| Yerleşim / üst-sol menü | `.dev/src/media/_topbar.css`, `.dev/src/resource/menu-hx21.js` |
| Türetilmiş renkler (kart/kanal/seri) | `menu-hx21.js` → `initPaletteRecolor()` |
| Gerçek-zamanlı grafik (ApexCharts) | `.dev/src/resource/realtime-apex.js`, `.dev/vendor/apexcharts.min.js` |
| Günlük konsolu | `terminal` tokenları + `.dev/src/media/components/_syslog.css` |

Ayrıntılı özelleştirme için [Yapılandırma ve Özelleştirme](customization.md), iç
yapı için [Mimari ve Değişiklikler](internals.md).

---

[◀ Dokümantasyon](index.md) · **Yönetim ve Kaldırma** · [Kurulum ▶](installation.md)
