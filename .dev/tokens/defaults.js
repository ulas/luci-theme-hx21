/**
 * Copyright (C) 2025 eamonxg <eamonxiong@gmail.com>
 * Licensed under the Apache License, Version 2.0.
 */

// Editable input colors per mode. Everything else is derived in spec.js.
// Linear palette: lavender brand oklch(0.567 0.158 275); product-level dark
// canvas oklch(0.159 0.005 264); cool low-chroma grays (hue ~264-275).
// Sekonic paleti: brand #3368A0, teal #66A3BF, sea #C8DFDB, cream #F2EFE7,
// ink #1b2a3a. Açık modda krem zemin + beyaz kartlar + mavi marka; koyu modda
// mavi tonlu koyu zemin, marka kontrast için biraz açıldı. Diğer her şey spec.js'te türer.
export const DEFAULTS = {
  light: {
    bg: "oklch(0.952 0.011 89.7)", // cream #F2EFE7
    surface: "oklch(1 0 0)", // white cards
    text: "oklch(0.200 0.034 250.8)", // koyu mürekkep (krem zeminde AA kontrast için)
    brand: "oklch(0.508 0.106 251.8)", // #3368A0
    on_brand: "oklch(1 0 0)",
    success: "oklch(0.58 0.15 150)",
    warning: "oklch(0.70 0.13 75)",
    danger: "oklch(0.55 0.20 25)",
    info: "oklch(0.685 0.075 228.9)", // teal #66A3BF
    overlay_base: "oklch(0 0 0)",
  },
  dark: {
    bg: "oklch(0.172 0.020 255)", // mavi tonlu koyu zemin
    surface: "oklch(0.215 0.020 255)",
    text: "oklch(0.920 0.010 255)",
    brand: "oklch(0.620 0.120 252)", // #3368A0 koyu modda biraz açık
    on_brand: "oklch(1 0 0)",
    success: "oklch(0.637 0.175 147)",
    warning: "oklch(0.80 0.12 80)",
    danger: "oklch(0.63 0.16 25)",
    info: "oklch(0.720 0.090 229)", // teal
    overlay_base: "oklch(0 0 0)",
  },
};
