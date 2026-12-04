#
# luci-theme-hx21 — Sekonic
# Based on luci-theme-shadcn, Copyright (C) 2026 eamonxg <eamonxiong@gmail.com>
# Licensed under the Apache License, Version 2.0.
#

include $(TOPDIR)/rules.mk

LUCI_TITLE:=HX21 — Brovi-style two-level LuCI theme (top menu + side submenu), light only
LUCI_DEPENDS:=+luci-base

PKG_VERSION:=1.0.0
PKG_RELEASE:=19
PKG_LICENSE:=Apache-2.0

LUCI_MINIFY_CSS:=
CONFIG_LUCI_CSSTIDY:=

include $(TOPDIR)/feeds/luci/luci.mk

# call BuildPackage - OpenWrt buildroot signature
