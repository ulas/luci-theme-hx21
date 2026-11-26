import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import test from "node:test";

// Sekonic Brovi yerleşimi klasik (tam sayfa) gezinme kullanır: no-reload
// router ve pre-paint sidebar önbelleği kaldırıldı. Testler yeni davranışı
// doğrular.

const footer = readFileSync(
  new URL("../../ucode/template/themes/hx21/footer.ut", import.meta.url),
  "utf8",
);
const boot = [...footer.matchAll(/<script>([\s\S]*?)<\/script>/g)]
  .map((match) => match[1])
  .find((script) => script.includes("L.require('menu-hx21')"));

test("footer loads menu + sidebar modules, not the no-reload router", () => {
  const requested = [];
  const L = {
    require(name) {
      requested.push(name);
      return new Promise(() => {});
    },
  };
  new Function("L", "window", boot)(L, {});
  assert.ok(requested.includes("menu-hx21"));
  assert.ok(requested.includes("sidebar-hx21"));
  assert.equal(requested.includes("router-hx21"), false);
});

const menuSource = readFileSync(
  new URL("../src/resource/menu-hx21.js", import.meta.url),
  "utf8",
);

test("sidebar chrome and controls are ready while the menu request is pending", async () => {
  const calls = [];
  let resolveMenu;
  const pendingMenu = new Promise((resolve) => {
    resolveMenu = resolve;
  });
  const menu = new Function(
    "baseclass",
    "ui",
    "document",
    "window",
    menuSource,
  )(
    { extend: (value) => value },
    { menu: { load: () => pendingMenu } },
    { dispatchEvent: (event) => calls.push(event.type) },
    { addEventListener: (event) => calls.push(event) },
  );
  menu.renderSidebarChrome = () => calls.push("chrome");
  menu.initUciIndicator = () => calls.push("indicator");
  menu.render = (tree) => calls.push(tree);
  menu.__init__();
  // Chrome ve gösterge menü RPC'sini beklemeden hazır.
  assert.deepEqual(calls, ["chrome", "indicator", "hx21-sidebar-ready"]);
  const tree = { children: {} };
  resolveMenu(tree);
  await pendingMenu;
  // Menü çözülünce render çağrılır; önbellek/pagehide yok.
  assert.deepEqual(calls, [
    "chrome",
    "indicator",
    "hx21-sidebar-ready",
    tree,
  ]);
});
