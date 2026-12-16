# DECISIONS – Jóváhagyott műszaki döntések

> **Státusz:** FÁZIS 1 – Projektalap létrehozása (D-01, D-02, D-03, D-04, D-05, D-06 döntés megerősítve)

Ez a dokumentum a folyamata során jóváhagyott műszaki döntéseket és azok indoklását tartalmazza.

---

## 1. Jóváhagyott döntések

| ID | Döntés | Indoklás | Jóváhajtva | Dátum |
|----|--------|----------|------------|-------|
| D-01 | Vezeték nélküli modul típusa: nRF24L01+ | Felhasználó jóváhagyása | Felhasználó | 2026. 12. 15. |
| D-02 | Tápfeszültségek: 3.3V minden komponenshez | Felhasználó döntése | Felhasználó | 2026. 12. 15. |
| D-03 | Szenzorok interfész típusa: AM2322 = I2C, DS18B20 = IO lábra (GPIO/OneWire) | Felhasználó döntése | Felhasználó | 2026. 12. 15. |
| D-04 | UART Kommunikáció: Igen, kivezetés tüskesorra | Felhasználó döntése | Felhasználó | 2026. 12. 15. |
| D-05 | RTC: külső 32 768 kHz kristály, CR2023 backup elem, MCU belső órajel | Felhasználó döntése | Felhasználó | 2026. 12. 15. |
| D-06 | E-ink kijelző tápellátása és vezérlőjelei: 3.3V, vezérlők is | Felhasználó döntése | Felhasználó | 2026. 12. 15. |

---

## 2. Függő / nyitott döntések

| ID | Téma | Várható döntési pont | Blokkoló információ |
|----|------|---------------------|---------------------|
| — | Nincs | — | — |

---

## 3. Döntési folyamat (PROJECT_BRIEF.md 6.2)

Minden új fő komponens kiválasztása előtt:

1. Mutasd be a javasolt alkatrészt.
2. Indokold a választást.
3. Sorold fel a lényeges elektromos paramétereket.
4. Jelezd az esetleges alternatívákat.
5. Várd meg a felhasználó jóváházását.

---

*Dokumentum állapota: FÁZIS 1 – összes döntés (D-01…D-06) jóváhagyva. Mechanikai doboz méretei elérhetők a documents/EW029F2.pdf-ben.*

## 4. Modul-specifikus döntések (FÁZIS 3)

### POWER modul – jóváhagyott alkatrészek

| ID | Döntés | Indoklás | Jóváhajtva | Dátum |
|----|--------|----------|------------|-------|
| D-07 | Akkumulátor: Li-ion 1 séma, 3.6V / 3.7V | PROJECT_BRIEF.md 2.2: „Akkumlátor 3.6v”, 1 hét/töltés | Felhasználó | 2026. 12. 15. |
| D-08 | Töltő IC: Li-ion 1 séma USB-C töltő IC | PROJECT_BRIEF.md 2.2: Töltés USB-C | Felhasználó | 2026. 12. 15. |
| D-09 | 3.3V LDO: AMS1117 3.3V, SOT-223, max 1A | FÁZIS 2 architektúra | Felhasználó | 2026. 12. 15. |
| D-10 | Elemvédelem: Overcharge / overdischarge / short circuit | PROJECT_BRIEF.md 1.1: biztonságos akkuhasználat | Felhasználó | 2026. 12. 15. |

### COMMUNICATION modul – jóváhagyott alkatrészek

| ID | Döntés | Indoklás | Jóváhajtva | Dátum |
|----|--------|----------|------------|-------|
| D-11 | Vezeték nélküli modul: nRF24L01+ (SPI2 interfészen) | D-01 döntés, PROJECT_BRIEF.md 2.5 | Felhasználó | 2026. 12. 15. |
| D-12 | UART kivezetés: dedikált MCU GPIO lábakra (TX, RX) | D-04 döntés, PROJECT_BRIEF.md 2.5 | Felhasználó | 2026. 12. 15. |

### DISPLAY modul – jóváhagyott alkatrészek

| ID | Döntés | Indoklás | Jóváhajtva | Dátum |
|----|--------|----------|------------|-------|
| D-13 | E-ink kijelző: SSD1680, 2.9 inch, 296x128 felbontás, SPI | PROJECT_BRIEF.md 2.3 | Felhasználó | 2026. 12. 15. |

### USER_INTERFACE modul – jóváhagyott alkatrészek

| ID | Döntés | Indoklás | Jóváhajtva | Dátum |
|----|--------|----------|------------|-------|
| D-14 | Beállítógombok mechanikai gombok | PROJECT_BRIEF.md 2.6: „Beállítógombok” | Felhasználó | 2026. 12. 15. |
| D-15 | Reset gomb | PROJECT_BRIEF.md 2.6: „Reset gomb” | Felhasználó | 2026. 12. 15. |
| D-16 | Állapotjelző LED | PROJECT_BRIEF.md 2.6: „Állapotjelző LED” | Felhasználó | 2026. 12. 15. |
| D-17 | USB csatlakozó (csak töltésre) | PROJECT_BRIEF.md 2.6: „USB csatlakozás, csak töltésre” | Felhasználó | 2026. 12. 15. |
| D-18 | Akkumulátorcsatlakozó | PROJECT_BRIEF.md 2.6: „Akkumulátorcsatlakozó” | Felhasználó | 2026. 12. 15. |
| D-19 | SWD csatlakozó 1x4-es pin: GND, SWCLK, SWDIO, VCC 3.3V | PROJECT_BRIEF.md 2.1: „SWD” | Felhasználó | 2026. 12. 15. |

### SENSORS_RTC modul – jóváhagyott alkatrészek

| ID | Döntés | Indoklás | Jóváhajtva | Dátum |
|----|--------|----------|------------|-------|
| D-21 | AM2322 szenzor I2C címe: 0x5C (alapértelmezett) | PROJECT_BRIEF.md 2.4 | Felhasználó | 2026. 12. 15. |
| D-22 | I2C függő resistorok: 4.7 kΩ 3.3V-ra, MCU oldalon | ARCHITECTURE.md | Felhasználó | 2026. 12. 15. |
| D-23 | DS18B20 horgászkodás: MCU oldali 3.3V tárolék, 3 vezetékes mód | PROJECT_BRIEF.md 2.4 | Felhasználó | 2026. 12. 15. |
| D-24 | RTC kristály elhelyezése: MCU mellett, SENSORS_RTC modulon | PROJECT_BRIEF.md 2.4: „önálló valós idejű óra” | Felhasználó | 2026. 12. 15. |
| D-25 | CR2023 backup elem alkalmasság: -20°C – +60°C | Adatlap ellenőrzése | Felhasználó | 2026. 12. 15. |
| D-20 | ESD védelem (sáv / TVS díoxid) | PROJECT_BRIEF.md 2.6: „ESD és egyéb szükséges védelem” | Felhasználó | 2026. 12. 15. |
