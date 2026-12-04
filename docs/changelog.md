[◀ Mimari](internals.md) · **Sürüm Geçmişi** · [Dokümantasyon ▶](index.md)

---

# Sürüm Geçmişi

Biçim [Keep a Changelog](https://keepachangelog.com/) esinli;
sürümleme `PKG_VERSION-PKG_RELEASE`.

## 1.0.0-26

### Düzeltildi
- **Memory/Storage göstergesi cihazda hiç uygulanmıyordu — hedefleme düzeltildi.**
  1.0.0-24'te dönüşüm `.ifacebox-body` kapsayıcısını tarıyordu; Overview'de bellek/
  depolama içeriği `.cbi-section` içinde ve tablo satırları olarak geldiğinden hiç
  eşleşmiyor, LuCI'nin orijinal çubukları kalıyordu. Artık `.cbi-progressbar`'lar
  doğrudan taranıp tablolarına göre gruplanıyor; orijinal tablo gizlenip (DOM'da
  kalır, LuCI yerinde günceller) her metrik kendi blok göstergesine çevriliyor.
  (Donut sürümünde bu sorun yoktu; C'ye geçerken kapsayıcı adına güvenilmişti.)

## 1.0.0-25

### Değişti
- **Memory göstergesi her fonksiyon için ayrı çubuk + lejant oldu.** Tek birleşik
  yığılmış çubukta hepsi gösterilemiyordu (Total Available dışarıda kalıyor, Buffered
  %0 görünmüyordu); artık her metrik (Total Available, Used, Buffered, Cached) kendi
  ince çubuğu + lejantı: başlık + dolgu + "değer / toplam (%)" satırı. Storage da
  birebir aynı dilde (Disk space, Temp space). Birleştirme ve etiket eşleştirmesi
  kalktı → dil-bağımsız. Orijinal satırlar gizli, LuCI yerinde güncelliyor,
  MutationObserver senkronluyor — ekstra polling yok.

## 1.0.0-24

### Değişti
- **Memory/Storage göstergeleri MİNİMAL yığılmış çubuğa çevrildi (tasarım bütünlüğü).**
  Bellek artık tek ince yığılmış çubuk + lejant: Used/Cached/Buffered segmentleri +
  hesaplanan Free (Total Available türetilmiş/örtüşen olduğu için segment değil).
  Segment değerleri `title`'daki gerçek değerden gösterilir, Free = toplam − (used+
  cached+buffered). Depolama (ayrı bölümler) aynı görsel dilde: her disk kendi
  Used/Free yığılmış çubuğu + lejantı (üstte bölüm adı), Free = toplam − used.
  Orijinal satırlar gizlenir, LuCI yerinde güncellemeye devam
  eder, MutationObserver senkronlar — ekstra polling yok. (Donut "çok yer tutuyor"
  bulunduğu için daha minimal C tipine geçildi.)

## 1.0.0-23

### Değişti
- **Memory/Storage göstergeleri DONUT (dairesel) tipe çevrildi.** Uzun yatay çubuklar
  yerine her metrik kompakt bir halka: açık track + net adaçayı yay, ortada yüzde,
  altında etiket ve değer; kartlar bölüm başına yatay ızgarada (Memory 4'lü, Storage 2'li).
  Orijinal progressbar satırı gizlenir ama DOM'da kalır; LuCI barı yerinde güncellediğinden
  (width + title) MutationObserver `title`/`style` değişimini izleyip donut yayını ve yüzdeyi
  senkronlar — ekstra polling yok, canlı güncelleme korunur. (1.0.0-22'deki yatay metre
  "çok uzun" bulunduğu için donut'a geçildi.)

## 1.0.0-21

### Değişti
- **LuCI aygıt ikonları Lucide'a çevrildi.** Arayüz/kablosuz kartlarındaki
  OpenWrt'nin klasik mavi içerik ikonları (ethernet, bridge, switch, wifi/anten,
  sinyal, tunnel, wireguard, vlan, vrf, alias, port durum) artık tema ikonlarıyla
  gösterilir: `/resources/icons/<tip>.svg` DOM taramasında Lucide karşılığıyla
  (ethernet→RJ45 port, bridge→waypoints, wifi/signal→wifi, tunnel→spline, …)
  değiştirilir ve mürekkebe düzleştirilir. Bilinmeyen tip (loading spinner vb.)
  dokunulmadan bırakılır; swap idempotenttir (yeniden render'da gözlemci tekrar
  uygular). Harita tek yerde: `menu-hx21.js` → `DEV_ICON_MAP`.

## 1.0.0-20

### Eklendi
- **Sol menü (ikinci seviye) ikonları.** Sidebar alt-sayfaları artık her satırda
  Lucide ikonuyla gelir (Overview→pano, Routing→rota, Firewall→kalkan, System Log→
  günlük, Processes→işlemci, Channel Analysis→sinyal, Realtime Graphs→grafik, vb.).
  Eşleşmeyen bir düğüm bölümün kendi ikonuna düşer, yani hiçbir satır ikonsuz/kırık
  kalmaz. İkon üst menüyle aynı stilde (siyaha düzleştirilmiş, pasifte %65 opaklık,
  aktif/hover'da tam). Haritalar tek yerde: `menu-hx21.js` → `SUB_ICON_MAP`.

## 1.0.0-19

### Düzeltildi
- **Arayüz kartı başlıkları (lan/wan…) zemin–yazı kontrastı.** Başlık zemini artık
  tam opak koyu palet tonu; yazı rengi tonun parlaklığına (WCAG bağıl luminans) göre
  otomatik seçilir — koyu zeminde **kırık beyaz** (#F6F6F6), açık zeminde mürekkep.
  Zone başlıklarına yalnız koyu tonlar atanır (`#185A44`/`#7B5E2E`/`#35745D`/
  `#6B5226`/`#4A6B5D`/`#5E4A24`), böylece her başlık kırık beyaz yazıyla ≥5:1 kontrast
  verir ve zonlar (yeşil lan ↔ kahve wan) ayrışır. Tek kontrol noktası:
  `menu-hx21.js` → `initPaletteRecolor()` (`bestFg` + `ZONE_PAL`).

## 1.0.0-18

### Değişti
- **Realtime grafikleri OpenWrt orijinaline döndü.** Özel saf-SVG çizgi-grafik modülü
  (`realtime-chart.js`) kaldırıldı — sayfa artık çok daha hızlı yükleniyor, grafik
  takası (FOUC) yok. Grafikler OpenWrt'nin orijinal çizimleridir; yalnızca renkleri
  ID bazlı CSS ile tema paletine çevrilir (`#load01/#rx/#rssi/#rate/#tcp` → koyu yeşil,
  `#load05/#tx/#udp` → tan, `#load15/#noise/#other` → açık adaçayı). Dolgu opaklığı
  düşük (0.14), çizgi kalın (1.8) tutularak üst üste binen seriler ayrık kalır.
  Kablosuz **hız** grafiği (`#rate`) de palete eklendi. Kanal analizi renkleri
  `menu-hx21.js` DOM taramasıyla palete çevrilmeye devam eder (siyah gradyan kaldırılır).

### Kaldırıldı
- Native grafik SVG'sini erken gizleyen FOUC kuralı (`_shared.css`) — artık grafik
  takası olmadığından gereksiz ve zararlıydı.

## 1.0.0-17

### Düzeltildi
- **Grafik yazı tipi**: SVG metinleri (eksen/etiket) artık tema fontunu (Montserrat)
  devralır (`font-family:inherit`) — varsayılan serif yerine.
- **Wireless -255 dBm hatası**: ham değer 0 iken sinyal -255 görünüyordu; native gibi
  kıstlandı (`(ham - min(ham,155)) - 100`), ham 0 → -100 dBm.
- **Connections boş "Veri toplanıyor"**: `conntrack` çağrısına `device:null` geçmesi
  kaldırıldı (native tek argüman kullanır); veri artık geliyor.

## 1.0.0-16

### Düzeltildi
- **Realtime grafikleri boş "Veri toplanıyor" kalıyordu.** rpc `expect` anahtarı
  yanlıştı (`{ '': [] }` → `{ result: [] }`); artık `luci.getRealtimeStats` verisi
  doğru okunuyor ve çizgiler doluyor.
- **Yenilemede eski grafik tipi kısa süre görünmesi (FOUC) giderildi.** Yerel LuCI
  grafik SVG'si (border'lı kutu içinde) CSS ile erkenden gizleniyor; hx21 çizgi
  grafiği `.hx21-chart` sarmalında görünür kalır. Grafik kutusunun siyah kenarı
  palete yumuşatıldı.

### Eklendi
- **Kanal analizi de çizgi grafiğe çevrildi.** Dolu-alan spektrumu yerine her ağ
  dolgusuz bir envelope ÇİZGİSİ olarak çizilir (x = kanal, y = dBm, ayrık tema
  renkleri, SSID etiketleri). Veri sayfadaki tarama tablosundan okunur; tablo
  güncellendikçe yeniden çizilir.

## 1.0.0-15

### Değişti
- **ApexCharts kaldırıldı; realtime grafikleri h173dash tarzı hafif saf-SVG çizgi
  grafiklerine geçirildi.** 960K'lık harici kütüphane yerine `realtime-chart.js`
  (h173dash LineChart portu): her seri ayrık tema renginde (adaçayı/tan/koyu adaçayı)
  net bir çizgi + ince alan dolgusu, y ekseni etiketleri ve lejant son değerlerle.
  Veri yine `luci.getRealtimeStats`'tan. `apexcharts.min.js` ve `copy:vendor` adımı
  kaldırıldı.

## 1.0.0-14

### Doküman
- "Yönetim ve Kaldırma" sayfası eklendi (`docs/management.md`): tema değiştirme,
  realtime ApexCharts'ı kapatma, tam kaldırma, kurulum ayak izi ve işlev→dosya
  referansı.

## 1.0.0-13

### Değişti
- Realtime ApexCharts çizgi renkleri tema paletine hizalandı: marka adaçayı
  `#6D9886`, tan `#B39C76`, koyu adaçayı `#4A6B5D`.

## 1.0.0-12

### Değişti
- **Realtime grafikleri ApexCharts çizgi grafiklerine çevrildi.** Load / Bandwidth
  / Wireless / Connections sayfalarında LuCI'nin üst üste binen yarı-saydam ALAN
  grafikleri yerine, her seri ayrık palet renginde net bir ÇİZGİ ile gösterilir
  (katman bindirme sorunu çözüldü). Veri yerel grafiğin kullandığı aynı rpc'den
  (`luci.getRealtimeStats`) alınır; anlık/ortalama/tepe tabloları olduğu gibi kalır.
  Yeni `realtime-apex.js` modülü yerel grafik SVG'lerini (polyline id'lerinden
  tanıyıp, arayüzü `[data-tab]`'tan alarak) bulup gizler, ApexCharts çizgi grafiği
  koyar. ApexCharts yalnız realtime sayfalarında yüklenir. h173dash ile tutarlı
  çizgi-grafik yaklaşımı.

## 1.0.0-11

### Değişti
- **Grafik tonları belirginleştirildi (tüm grafikler).** Kanal analizi ve
  gerçek-zamanlı grafiklerde (Load/Bandwidth/Wireless/Connections) toprak palet
  tonları birbirine çok yakın olduğundan ağlar/seriler ayırt edilemiyordu. Palet
  ailesi korunarak tonlar soğuk (adaçayı) ve sıcak (tan) dönüşümlü, açıklık geniş
  yayılmış yeni bir ayrık sete geçirildi; örtüşen alanlarda bile seriler net
  ayrışıyor. Gerçek-zamanlı üçlü: koyu yeşil / tan / açık adaçayı.

## 1.0.0-10

### Değişti
- **Bütünlük: tüm adaçayı metinler okunur koyu tona alındı.** Kalan parlak
  `#6D9886` metin aksanları (bağlantılar, satır-içi kod, modal vurgu, komut
  paleti öğeleri) `primary_strong` (koyu adaçayı) ile değiştirildi — açık zeminde
  AA uyumlu ve tüm arayüzle tutarlı. Parlak `#6D9886` artık yalnız dolu/aksan,
  kenar ve odak halkası için.

## 1.0.0-9

### Değişti
- **Renkli zeminli metinler tek merkezden tutarlı hale getirildi.** Yeni
  `primary_strong` (koyu adaçayı) token'ı eklendi; parlak #6D9886 metin
  taşıyamayacak kadar açık olduğundan (ink ~3.9:1, beyaz ~3.1:1 — AA altı), tüm
  dolu adaçayı yüzeyler bu koyu tonu + kırık beyaz metin kullanır (AA ~4.8:1):
  birincil/eylem butonları (Sync, Edit, Apply, Reload, Add), login butonu, okunmamış
  rozeti ve aktif bağlantı başlığı (IPv4 Upstream). Yumuşak butonlar (Save/Add) ve
  dropdown seçili öğe de parlak yerine koyu adaçayı metne alındı. Parlak #6D9886
  aksan/kenar/halka için korunur. Tek kontrol noktası: `spec.js` → `primary_strong`.

## 1.0.0-8

### Düzeltildi
- **Kapsamlı renk denetimi — palet dışı renk bırakılmadı.**
  - **Port durum çubukları** (Status → Overview) artık palet tonlarında. Çubuklar
    LuCI'nin `--zone-color-rgb` özel değişkenini kullanıyor ve tema onu `!important`
    ile boyadığından, `initPaletteRecolor()` artık değişkenin değerini palet tonunun
    RGB üçlüsüne çeviriyor (interface kartları da bu yolu kullanıyorsa kapsanır).
  - **Aktif bağlantı başlığı** (ör. IPv4 Upstream): adaçayı + ink metin WCAG AA'yı
    geçmiyordu (~3.9:1). Koyu adaçayı zemin + kırık beyaz metinle belirginleşti
    (~4.8:1), yeşil kimlik korundu.
  - Konsol şiddet tonu "warn" palet bej hue'suna (78.6) çekildi (amber değil);
    `warning` tokenları da palet hue'suna hizalandı. Denetim: tema CSS/tokenları
    palet-saf (yabancı hue yok).

## 1.0.0-7

### Değişti
- Günlük konsolu zemini **kırık beyaz (`#F6F6F6`)** yapıldı (bej yerine); ink
  metin ve okunur şiddet tonları korunur.

## 1.0.0-6

### Değişti
- **Günlük konsolu palete çekildi.** Status → System Log artık bej zemin
  (`#D9CAB3`) üzerinde ink metinle gösterilir (koyu terminal yerine). Şiddet
  vurguları bej üzerinde okunur palet tonlarına alındı (notice/info koyu adaçayı,
  warn koyu amber/tan, err ink). `terminal` tokenları + `_syslog.css`.

## 1.0.0-5

### Düzeltildi
- **Kurulum betiği yerel arşivi yok sayıyordu.** `install.sh` her çalıştırmada
  dosyaları GitHub deposundan indiriyordu; bu yüzden gönderilen arşivdeki
  güncellemeler (gerçek-zamanlı grafik CSS'i, renk boyama JS'i) cihaza hiç
  ulaşmıyordu. Artık betik, çıkarılmış arşivin içinden çalıştırıldığında
  yanındaki dosyaları kullanır (indirme yok). Arayüz kartı başlıkları da
  `!important` ile yazılır.

## 1.0.0-4

### Düzeltildi
- **Türetilmiş renklerin boyanma mekanizması düzeltildi.** 1.0.0-3'teki fonksiyon
  yaması (derive_color / Zone.getColor) görünüm render'ıyla yarışıp bazen hiç
  uygulanmıyordu. Artık `initPaletteRecolor()`, arayüz kartı başlıklarını ve kanal
  analizi SVG alanlarını **render sonrası DOM üzerinde** palete çevirir; her ayrı
  kaynak renk karşılaşma sırasına göre ayrı bir palet tonu alır (alan dolgusu ile
  çizgisi aynı tonu paylaşır), yeniden çizilen yüzeyler `MutationObserver` ile
  tekrar boyanır. Zamanlama yarışı yok.

## 1.0.0-3

### Değişti
- **Türetilmiş renkler palete çekildi.** Network → Interfaces kart başlıkları
  (lan yeşil / wan kırmızı firewall zone renkleri), Status → Channel Analysis
  SSID alanları ve ada göre türeyen istatistik serileri artık Sekonic palet ton
  aralığından deterministik bir eşleme kullanır. `menu-hx21.js` içindeki
  `patchPaletteColors()`, paylaşılan `tools.prng.derive_color` ve firewall
  `Zone.getColor` metodunu değiştirir (lan/wan sabit renkleri dâhil). Sistem
  Günlüğü kutusu tek renkli koyu terminal olduğundan değiştirilmedi.

## 1.0.0-2

### Değişti
- **Gerçek-zamanlı grafikler palete çekildi.** Status → Realtime Graphs
  (Load / Bandwidth / Wireless / Connections) LuCI'nin varsayılan
  kırmızı/turuncu/mavi/yeşil renkleri yerine Sekonic tonlarında çizilir
  (`#6D9886` / `#B39C76` / `#5C8674`). Lejant alt-çizgileri de aynı palete alındı.
  LuCI SVG kaynakları değiştirilmedi; `_shared.css` içinde `<polyline>`
  kimlikleriyle `!important` eşlemesi yapıldı.
- Üst ve sol menü yazı boyutları yeniden dengelendi.
- Marka (router adı) bağlantısı LuCI genel bakışına yönlendirildi.

### Doküman
- Profesyonel, indeksli dokümantasyon seti eklendi (`docs/`).

## 1.0.0-1

### Eklendi
- İlk sürüm: Brovi H173-386 tarzı iki seviyeli LuCI teması.
- Sekonic paleti (`#6D9886` / `#D9CAB3` / `#F6F6F6` / `#212121`), Montserrat, Lucide.
- ⌘K komut paleti, yalnız light tema, saf LuCI (modem çağrısı yok).
- Masaüstü + mobil iki seviyeli gezinme.

---

[◀ Mimari](internals.md) · **Sürüm Geçmişi** · [Dokümantasyon ▶](index.md)
