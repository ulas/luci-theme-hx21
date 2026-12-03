#!/bin/sh
# luci-theme-hx21 — kaldırma betiği (ROUTER üzerinde çalıştırın)
#
# Kullanım:
#   sh uninstall.sh
#
# Yaptıkları:
#   1) hx21 aktif temaysa varsayılan temaya (bootstrap ya da ilk mevcut) döner
#   2) Yalnız temaya ait dosyaları siler (paylaşılan resources klasörünü SİLMEZ)
#   3) LuCI önbelleğini temizler

NAME="hx21"
FALLBACK="/luci-static/bootstrap"

echo "==> luci-theme-hx21 kaldırılıyor"

# 1) Aktif tema hx21 ise başka bir temaya geç
cur="$(uci -q get luci.main.mediaurlbase 2>/dev/null || echo '')"
case "$cur" in
  */"$NAME")
    if [ -d /www/luci-static/bootstrap ]; then
      fb="$FALLBACK"
    else
      alt="$(uci -q show luci 2>/dev/null | sed -n 's/^luci\.themes\.\([^=]*\)=.*/\1/p' | grep -iv "$NAME" | head -1)"
      fb="$(uci -q get "luci.themes.$alt" 2>/dev/null || echo "$FALLBACK")"
    fi
    uci set luci.main.mediaurlbase="$fb"
    echo "    aktif tema -> $fb"
    ;;
  *)
    echo "    aktif tema hx21 değil, dokunulmadı"
    ;;
esac
uci -q delete luci.themes.HX21 2>/dev/null || true
uci -q delete luci.themes.Hx21 2>/dev/null || true
uci -q delete luci.themes.hx21 2>/dev/null || true
uci commit luci 2>/dev/null || true

# 2) Tema dosyalarını sil (yalnız temaya ait olanlar)
rm -rf "/www/luci-static/$NAME"
rm -f  /www/luci-static/resources/menu-hx21.js \
       /www/luci-static/resources/sidebar-hx21.js \
       /www/luci-static/resources/router-hx21.js \
       /www/luci-static/resources/realtime-apex.js
rm -rf "/usr/share/ucode/luci/template/themes/$NAME"
rm -f  /etc/uci-defaults/30_luci-theme-hx21
echo "    dosyalar silindi"

# 3) LuCI önbelleğini temizle
rm -f /tmp/luci-indexcache* 2>/dev/null || true
rm -rf /tmp/luci-modulecache 2>/dev/null || true

echo "==> Tamamlandı. Tarayıcıda Ctrl+Shift+R yapın."
echo "    (Paketle kurduysanız bunun yerine: apk del luci-theme-hx21)"
