// Theme identity read by the Vite build (vite.config.ts) and the devkit dev
// layer / bins (@eamonxg/luci-theme-devkit). Everything theme-specific lives
// here; the machinery is generic.
export default {
  name: "hx21", // media dir (/luci-static/hx21) + ucode theme dir
  css: ["main", "login"], // src/media/<e>.css → /luci-static/hx21/<e>.css
  resources: ["menu-hx21", "sidebar-hx21"], // served at /luci-static/resources/<m>.js in dev
  assets: { dir: "public/hx21", only: /^icons\/[^/]+\.svg$/ }, // only icons served in dev
  patchAliases: {},
};
