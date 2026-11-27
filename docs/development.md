[◀ Yapılandırma](customization.md) · **Geliştirme** · [Mimari ▶](internals.md)

---

# Geliştirme

## İçindekiler

- [Gereksinimler](#gereksinimler)
- [Derleme](#derleme)
- [Testler ve denetimler](#testler-ve-denetimler)
- [Proje yapısı](#proje-yapısı)

---

## Gereksinimler

- Node **^20.19.0 || >=22.12.0**
- pnpm **12+**

---

## Derleme

```sh
cd .dev
pnpm install
pnpm build        # → ../htdocs/luci-static/hx21/
```

Derleme TailwindCSS v4 + Vite kullanır. Çıktı (`main.css`, `login.css`,
Montserrat woff2, patch'ler) doğrudan `htdocs/luci-static/hx21/` içine yazılır.

---

## Testler ve denetimler

| Komut | Amaç |
|-------|------|
| `pnpm test` | Birim testleri (`node --test`) |
| `pnpm check:colors` | Derlenmiş CSS'te çalışma-zamanı token renk fonksiyonu kalmadığını doğrular |
| `pnpm check:contrast` | Token kontrastlarını WCAG AA'ya göre denetler |
| `pnpm gen:tokens` | Paletten token'ları yeniden üretir |

Değişiklikten sonra en azından `pnpm build && pnpm test` çalıştırın.

---

## Proje yapısı

```
luci-theme-hx21/
├─ Makefile                 # OpenWrt paket tanımı (PKG_VERSION / PKG_RELEASE)
├─ install.sh               # GitHub'dan/yerelden cihaza kurulum betiği
├─ htdocs/luci-static/hx21/ # derlenmiş çıktı (CSS, font, ikon)
├─ ucode/template/themes/hx21/
│  ├─ header.ut             # üst bar + iki seviyeli gövde
│  └─ footer.ut             # #app-body kapanışı
├─ root/                    # cihaza giden ek dosyalar
├─ docs/                    # bu dokümantasyon
└─ .dev/                    # kaynak (derlenmeden önce)
   ├─ tokens/defaults.js    # çekirdek palet
   ├─ scripts/              # gen-tokens, denetim betikleri
   └─ src/
      ├─ media/             # CSS (_topbar, _shared, inter…)
      └─ resource/          # menu-hx21.js, sidebar-hx21.js
```

> `.dev/` yalnız kaynaktır ve cihaza kurulmaz; paket yalnız `htdocs`, `ucode`,
> `root` içeriğini taşır.

---

[◀ Yapılandırma](customization.md) · **Geliştirme** · [Mimari ▶](internals.md)
