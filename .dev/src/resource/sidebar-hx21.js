"use strict";
"require baseclass";

/**
 * Sekonic Brovi yerleşimi: sol alt-menü yalnız dar ekranda çekmece olur.
 * Dark mod yok, masaüstü daraltma yok — sadece mobil çekmece aç/kapa.
 */
return baseclass.extend({
  __init__() {
    const start = () => this._start();
    if (document.getElementById("sidebar")) start();
    else
      document.addEventListener("hx21-sidebar-ready", start, { once: true });
  },

  _start() {
    const sidebar = document.getElementById("sidebar");
    const overlay = document.getElementById("sidebar-overlay");
    const burger = document.getElementById("topnav-hamburger");
    if (!sidebar) return;

    if (burger)
      burger.addEventListener("click", (e) => {
        e.preventDefault();
        this.toggleDrawer();
      });
    if (overlay) overlay.addEventListener("click", () => this.closeDrawer());

    // Esc ile kapat
    document.addEventListener("keydown", (e) => {
      if (e.key === "Escape") this.closeDrawer();
    });
  },

  openDrawer() {
    const sidebar = document.getElementById("sidebar");
    const overlay = document.getElementById("sidebar-overlay");
    if (sidebar) sidebar.setAttribute("data-drawer-open", "true");
    if (overlay) overlay.classList.add("active");
  },

  closeDrawer() {
    const sidebar = document.getElementById("sidebar");
    const overlay = document.getElementById("sidebar-overlay");
    if (sidebar) sidebar.setAttribute("data-drawer-open", "false");
    if (overlay) overlay.classList.remove("active");
  },

  toggleDrawer() {
    const sidebar = document.getElementById("sidebar");
    if (!sidebar) return;
    if (sidebar.getAttribute("data-drawer-open") === "true") this.closeDrawer();
    else this.openDrawer();
  },

  // menu-hx21.closeSurfaces() iyimser çağırır — var olsun, zararsız.
  _hideCollapsedPopover() {},
});
