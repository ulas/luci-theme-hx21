#!/bin/sh
# luci-theme-hx21 — GitHub'dan kurulum (ROUTER üzerinde çalıştırın)
#
# Derleme gerektirmez: tema saf CSS/JS/ucode olduğundan repo arşivini indirip
# dosyaları doğrudan yerine kopyalar ve temayı etkinleştirir.
#
# Kullanım (router SSH içinde):
#   REPO=KULLANICI/luci-theme-hx21 sh install.sh
#   # veya:
#   sh install.sh KULLANICI/luci-theme-hx21 [dal]
#
# Tek satırda (feed/release gerekmez):
#   wget -qO- https://raw.githubusercontent.com/KULLANICI/luci-theme-hx21/main/install.sh \
#     | REPO=KULLANICI/luci-theme-hx21 sh
set -eu

REPO="${1:-${REPO:-ulas/luci-theme-hx21}}"
BRANCH="${2:-${BRANCH:-main}}"
NAME="hx21"

case "$REPO" in
  */*) : ;;
  *) echo "HATA: REPO 'kullanıcı/depo' biçiminde olmalı (örn. sekonic/luci-theme-hx21)"; exit 1 ;;
esac
case "$REPO" in
  KULLANICI/*) echo "HATA: REPO'yu kendi GitHub kullanıcı adınızla verin:"; \
               echo "  REPO=<kullanıcı>/luci-theme-hx21 sh install.sh"; exit 1 ;;
esac

TMP="/tmp/luci-theme-${NAME}.$$"
mkdir -p "$TMP"
trap 'rm -rf "$TMP"' EXIT

URL="https://codeload.github.com/$REPO/tar.gz/refs/heads/$BRANCH"
echo "==> İndiriliyor: $URL"
if command -v wget >/dev/null 2>&1; then
  wget -qO "$TMP/src.tgz" "$URL" || wget --no-check-certificate -qO "$TMP/src.tgz" "$URL"
elif command -v uclient-fetch >/dev/null 2>&1; then
  uclient-fetch -qO "$TMP/src.tgz" "$URL" || uclient-fetch --no-check-certificate -qO "$TMP/src.tgz" "$URL"
elif command -v curl >/dev/null 2>&1; then
  curl -fsSL "$URL" -o "$TMP/src.tgz"
else
  echo "HATA: wget / uclient-fetch / curl bulunamadı."; exit 1
fi

echo "==> Açılıyor"
tar xzf "$TMP/src.tgz" -C "$TMP"
SRC="$(find "$TMP" -maxdepth 1 -type d -name '*luci-theme-*' | head -1)"
[ -n "$SRC" ] && [ -d "$SRC/htdocs/luci-static/$NAME" ] || {
  echo "HATA: Arşiv beklenen yapıda değil (htdocs/luci-static/$NAME yok)."; exit 1; }

echo "==> Dosyalar yerleştiriliyor"
mkdir -p "/www/luci-static/$NAME" /www/luci-static/resources \
         "/usr/share/ucode/luci/template/themes/$NAME"
cp -r "$SRC/htdocs/luci-static/$NAME/." "/www/luci-static/$NAME/"
cp -r "$SRC/htdocs/luci-static/resources/." "/www/luci-static/resources/"
cp -r "$SRC/ucode/template/themes/$NAME/." "/usr/share/ucode/luci/template/themes/$NAME/"

echo "==> Tema kaydediliyor ve etkinleştiriliyor"
uci -q get luci.themes.HX21 >/dev/null 2>&1 || uci set luci.themes.HX21="/luci-static/$NAME"
uci set luci.main.mediaurlbase="/luci-static/$NAME"
uci commit luci

echo ""
echo "==> Bitti. Tarayıcıyı yenileyin."
echo "    Başka bir tema seçmek için: LuCI → System → Design → HX21"
echo "    Kaldırma: System → Design'dan başka tema seçin; dosyalar:"
echo "      rm -rf /www/luci-static/$NAME /usr/share/ucode/luci/template/themes/$NAME"
