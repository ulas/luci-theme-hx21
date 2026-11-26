/**
 * Copyright (C) 2025 eamonxg <eamonxiong@gmail.com>
 * Licensed under the Apache License, Version 2.0.
 */

// Düzenlenebilir giriş renkleri; gerisi spec.js'te türer. Yalnız light.
// Sekonic paleti: ink #212121, adaçayı #6D9886, bej #D9CAB3, kırık beyaz #F6F6F6.
// Palette'te kırmızı/mavi yok: marka+başarı = adaçayı, ikincil/uyarı = bej,
// yıkıcı (danger) = ink. Adaçayı buton üstünde metin ink (AA 4.97:1).
export const DEFAULTS = {
  light: {
    bg: "oklch(0.973 0 0)", // #F6F6F6 kırık beyaz zemin
    surface: "oklch(1 0 0)", // beyaz kart
    text: "oklch(0.248 0 0)", // #212121 ink
    brand: "oklch(0.643 0.054 166.9)", // #6D9886 adaçayı
    beige: "oklch(0.845 0.035 78.6)", // #D9CAB3 bej (ikincil yüzeyler)
    on_brand: "oklch(0.248 0 0)", // adaçayı buton üstünde ink metin
    success: "oklch(0.643 0.054 166.9)", // adaçayı
    warning: "oklch(0.845 0.035 78.6)", // bej
    danger: "oklch(0.248 0 0)", // ink (palette'te kırmızı yok)
    info: "oklch(0.643 0.054 166.9)", // adaçayı
    overlay_base: "oklch(0 0 0)",
  },
};
