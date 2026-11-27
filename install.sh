#!/bin/sh
# luci-theme-hx21 — GitHub'dan kurulum (ROUTER üzerinde çalıştırın)
#
# Derleme gerektirmez: tema saf CSS/JS/ucode olduğundan repo arşivini indirip
# dosyaları yerine kopyalar, temayı etkinleştirir, LuCI önbelleğini temizler.
#
# Kullanım (router SSH içinde):
#   REPO=ulas/luci-theme-hx21 sh install.sh
#   sh install.sh ulas/luci-theme-hx21 [dal]
#
# Tek satırda:
#   wget -qO- https://raw.githubusercontent.com/ulas/luci-theme-hx21/main/install.sh \
#     | REPO=ulas/luci-theme-hx21 sh
set -eu

REPO="${1:-${REPO:-ulas/luci-theme-hx21}}"
BRANCH="${2:-${BRANCH:-main}}"
NAME="hx21"

case "$REPO" in */*) : ;; *) echo "HATA: REPO 'kullanıcı/depo' olmalı"; exit 1 ;; esac

TMP="/tmp/luci-theme-${NAME}.$$"
mkdir -p "$TMP"
trap 'rm -rf "$TMP"' EXIT

fetch() { # $1 url  $2 out
  if command -v wget >/dev/null 2>&1; then
    wget -qO "$2" "$1" || wget --no-check-certificate -qO "$2" "$1"
  elif command -v uclient-fetch >/dev/null 2>&1; then
    uclient-fetch -qO "$2" "$1" || uclient-fetch --no-check-certificate -qO "$2" "$1"
  elif command -v curl >/dev/null 2>&1; then
    curl -fsSL "$1" -o "$2"
  else
    echo "HATA: wget / uclient-fetch / curl yok."; exit 1
  fi
}

SRC=""

# Yerel mod: betik, çıkarılmış bir arşivin içinden çalıştırıldıysa (tema
# dosyaları betiğin yanındaysa) indirme yapma, yanındaki dosyaları kullan.
# `wget ... | sh` ile çalıştırıldığında $0 betik yolu olmaz, bu kontrol
# sessizce başarısız olur ve aşağıdaki indirme devreye girer.
SELF_DIR="$(cd "$(dirname "$0")" 2>/dev/null && pwd)"
if [ -n "$SELF_DIR" ] && [ -d "$SELF_DIR/htdocs/luci-static/$NAME" ]; then
  SRC="$SELF_DIR"
  echo "==> Yerel kaynak kullanılıyor (indirme yok): $SRC"
fi

# Yerel kaynak yoksa GitHub'dan indir. Dalı dene: önce verilen, sonra master.
if [ -z "$SRC" ]; then
  for br in "$BRANCH" master; do
    URL="https://codeload.github.com/$REPO/tar.gz/refs/heads/$br"
    echo "==> İndiriliyor: $URL"
    if fetch "$URL" "$TMP/src.tgz" && tar xzf "$TMP/src.tgz" -C "$TMP" 2>/dev/null; then
      SRC="$(find "$TMP" -maxdepth 1 -type d ! -path "$TMP" | head -1)"
      [ -n "$SRC" ] && [ -d "$SRC/htdocs/luci-static/$NAME" ] && { BRANCH="$br"; break; }
      SRC=""
    fi
  done
fi

if [ -z "$SRC" ]; then
  echo "HATA: Arşivde htdocs/luci-static/$NAME bulunamadı."
  echo "  Olası neden: derlenmiş htdocs repoya commit edilmemiş ya da dal adı farklı."
  echo "  Kontrol:  https://github.com/$REPO/tree/$BRANCH/htdocs/luci-static/$NAME"
  echo "  htdocs commit'li mi?  Yerelde:  git add -f htdocs && git commit && git push"
  exit 1
fi
echo "==> Kaynak: $SRC ($BRANCH)"

echo "==> Dosyalar yerleştiriliyor"
mkdir -p "/www/luci-static/$NAME" /www/luci-static/resources \
         "/usr/share/ucode/luci/template/themes/$NAME"
cp -rf "$SRC/htdocs/luci-static/$NAME/." "/www/luci-static/$NAME/"
cp -rf "$SRC/htdocs/luci-static/resources/." /www/luci-static/resources/
cp -rf "$SRC/ucode/template/themes/$NAME/." "/usr/share/ucode/luci/template/themes/$NAME/"
[ -d "$SRC/root" ] && cp -rf "$SRC/root/." /
chmod -R 755 "/www/luci-static/$NAME" "/usr/share/ucode/luci/template/themes/$NAME"

echo "==> uci-defaults (varsa) çalıştırılıyor"
for f in /etc/uci-defaults/*"$NAME"*; do [ -f "$f" ] && sh "$f" && rm -f "$f"; done

echo "==> Tema kaydediliyor ve etkinleştiriliyor"
uci -q delete luci.themes.Hx21 2>/dev/null || true
uci -q delete luci.themes.hx21 2>/dev/null || true
uci set luci.themes.HX21="/luci-static/$NAME"
uci set luci.main.mediaurlbase="/luci-static/$NAME"
uci commit luci

echo "==> LuCI önbelleği temizleniyor, servisler yenileniyor"
rm -rf /tmp/luci-indexcache /tmp/luci-modulecache 2>/dev/null || true
/etc/init.d/rpcd restart 2>/dev/null || true
/etc/init.d/uhttpd restart 2>/dev/null || true

echo ""
echo "==> Bitti. Tarayıcıyı Ctrl+Shift+R ile yenileyin."
echo "    Başka tema: LuCI → System → Design."
