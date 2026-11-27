[◀ Dokümantasyon](index.md) · **Kurulum** · [Yapılandırma ▶](customization.md)

---

# Kurulum

Üç yöntem vardır. Çoğu kullanıcı için **A** en kolayıdır; kalıcı ve paket
yöneticisiyle yönetilen bir kurulum için **B**'yi kullanın.

## İçindekiler

- [Önkoşullar](#önkoşullar)
- [A) GitHub betiği (derleme yok)](#a-github-betiği-derleme-yok)
- [B) OpenWrt paketi (.apk / .ipk)](#b-openwrt-paketi-apk--ipk)
- [C) Elle kopyalama](#c-elle-kopyalama)
- [Temayı etkinleştirme / değiştirme](#temayı-etkinleştirme--değiştirme)
- [Kaldırma](#kaldırma)

---

## Önkoşullar

- OpenWrt **23.05+** (ucode şablon motoru ve LuCI JS API'leri gerekir).
- Router'a SSH erişimi (`root`).
- LuCI kurulu (`luci-base`).

---

## A) GitHub betiği (derleme yok)

Router'a SSH ile bağlanıp:

```sh
wget -qO- https://raw.githubusercontent.com/ulas/luci-theme-hx21/main/install.sh \
  | REPO=ulas/luci-theme-hx21 sh
```

> **Önemli:** Bu biçim dosyaları **GitHub deposundan** indirir. Elinizdeki
> arşivi (tarball) kurmak istiyorsanız aşağıdaki yerel moda bakın — aksi hâlde
> betik yereldeki dosyaları değil, depodaki sürümü kurar.

### Yerel arşivden kurulum (tarball)

Arşivi router'a kopyalayıp **içine girerek** betiği çalıştırın; betik yanındaki
dosyaları görünce indirme yapmaz:

```sh
tar -xzf luci-theme-hx21.tar.gz -C /tmp/hx21 && cd /tmp/hx21
sh install.sh
# çıktıda "Yerel kaynak kullanılıyor (indirme yok)" görmelisiniz
```

Betik tema dosyalarını indirir, şu konumlara kopyalar ve temayı etkinleştirir:

| Kaynak | Hedef |
|--------|-------|
| `htdocs/luci-static/hx21` | `/www/luci-static/hx21` |
| `htdocs/luci-static/resources/*` | `/www/luci-static/resources/` |
| `ucode/template/themes/hx21` | `/usr/share/ucode/luci/template/themes/hx21` |

---

## B) OpenWrt paketi (.apk / .ipk)

Cihazınızın sürümüne uygun OpenWrt SDK ile:

```sh
cp -r luci-theme-hx21 "$SDK/package/luci-theme-hx21"
cd "$SDK"
./scripts/feeds update -a && ./scripts/feeds install -a
make package/luci-theme-hx21/compile V=s
# çıktı: bin/packages/<arch>/luci/luci-theme-hx21_1.0.0-2_all.apk (veya .ipk)
```

Cihazda:

```sh
apk add --allow-untrusted luci-theme-hx21_1.0.0-2_all.apk
# veya eski sürümlerde:
opkg install luci-theme-hx21_1.0.0-2_all.ipk
```

---

## C) Elle kopyalama

Derlenmiş çıktıyı doğrudan cihaza atmak için:

```sh
scp -r htdocs/luci-static/hx21           root@192.168.1.1:/www/luci-static/
scp    htdocs/luci-static/resources/*.js root@192.168.1.1:/www/luci-static/resources/
scp -r ucode/template/themes/hx21        root@192.168.1.1:/usr/share/ucode/luci/template/themes/
ssh root@192.168.1.1 \
  "uci set luci.themes.HX21=/luci-static/hx21; \
   uci set luci.main.mediaurlbase=/luci-static/hx21; uci commit luci"
```

> Yalnız grafik renklerini güncellemek istiyorsanız tek dosya yeter:
> `htdocs/luci-static/hx21/main.css` → `/www/luci-static/hx21/main.css`.

---

## Temayı etkinleştirme / değiştirme

LuCI arayüzünden: **System → Design → HX21**.

Komut satırından:

```sh
uci set luci.main.mediaurlbase=/luci-static/hx21
uci commit luci
```

Kurulumdan sonra tarayıcı önbelleğini temizleyin (**Ctrl+F5**).

---

## Kaldırma

Başka bir temaya geçmek için **System → Design**'dan farklı bir tema seçmeniz
yeterlidir. Dosyaları tamamen silmek için:

```sh
rm -rf /www/luci-static/hx21 /usr/share/ucode/luci/template/themes/hx21
uci set luci.main.mediaurlbase=/luci-static/bootstrap
uci commit luci
```

---

[◀ Dokümantasyon](index.md) · **Kurulum** · [Yapılandırma ▶](customization.md)
