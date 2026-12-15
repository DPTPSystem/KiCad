# POWER Modul – Tápellátási tervezés

## 1. Jóváhagyott alkatrészek (D-07…D-10)

| Komponens | Típus | Indoklás |
|-----------|-------|----------|
| Akkumulátor | Li-ion 1 séma, 3.6V / 3.7V | PROJECT_BRIEF.md 2.2: „Akkumlátor 3.6v”, 1 hét/töltés |
| Töltő IC | Li-ion 1 séma USB-C töltő IC | PROJECT_BRIEF.md 2.2: Töltés USB-C |
| 3.3V LDO | AMS1117 3.3V, SOT-223, max 1A | FÁZIS 2 architektúra |
| Elemvédelem | Overcharge / overdischarge / short circuit | PROJECT_BRIEF.md 1.1: biztonságos akkuhasználat |

---

## 2. Fogyasztók tápigényei (becslés)

| Komponens | Aktív fogyasztás | Nyugalmi fogyasztás | Megjegyzés |
|-----------|-----------------|---------------------|------------|
| STM32F072CB | ~8-10 mA @ 48 MHz | ~2-5 µA (Sleep) | Adatlap alapján |
| E-ink SSD1680 | Aktív frissítéskor több mA | Alacsony | Ritkán aktív |
| nRF24L01+ | RX ~12-14 mA / TX ~11-13 mA | ~900 nA (Power Down) | Adatlap alapján |
| AM2322 | ~1-2 mA | ~1 µA | Adatlap alapján |
| DS18B20 | ~1 mA | ~1 µA | Adatlap alapján |
| RTC (külső kristály) | — | ~1-2 µA | Adatlap alapján |
| LED | ~2-5 mA | 0 | Csak indikátor |

**Becsült átlagos aktív fogyasztás:** ~15-25 mA  
**Becsült nyugalmi fogyasztás:** ~10-20 µA  

---

## 3. Üzemidő-számítás (követelmény: 1 hét / 168 óra)

| Mod | Fogyasztás | Ütem | Napi fogyasztás |
|-----|-----------|------|-----------------|
| Aktív mérés + küldés | ~20 mA | 5% | 20 mA × 0.05 × 24 h = 24 mAh |
| Alvó mód | ~15 µA | 95% | 15 µA × 0.95 × 24 h ≈ 0.34 mAh |

**Napi összfogyasztás:** ~24.3 mAh/nap  
**1 heti összfogyasztás:** ~170 mAh  

**Javasolt akkumulátorkapacitás:** 1000 mAh Li-ion (biztonsági marginral)

---

## 4. Tápellátási architektúra

```
Akkumulator 3.6V ──► USB-C Töltő IC ──► AMS1117 3.3V LDO (SOT-223) ──► 3.3V busz ──► Minden komponens
      │                                       │
      │                                       ├─► MCU (STM32F072CB)
      │                                       ├─► E-ink kijelző (SSD1680)
      │                                       ├─► nRF24L01+
      │                                       ├─► AM2322 szenzor
      │                                       └─► DS18B20 szenzor
      │
      └─► RTC backup (CR2023) ──► RTC óramódul (külső 32.768 kHz kristály)
```

---

## 5. Tervezett kapcsolási lépések (következő feladatok)

1. Töltőáramkör megtervezése (USB-C → Li-ion 1 séma töltés)
2. Feszültségszabályozás (AMS1117 3.3V LDO)
3. Egyéni fogyasztók tápigényének meghatározása
4. Nyugalmi és aktív fogyasztás becslése
5. Várható üzemidő számítása
6. Védelem és biztonságos akkumulátorhasználat

---

*Dokumentum állapota: FÁZIS 3 – POWER modul, alkatrészecutablek és tápigény-számítások elkészítve.*