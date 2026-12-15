# REQUIREMENTS – Funkcionális és műszaki követelmények

> **Státusz:** FÁZIS 1 – Projektalap létrehozása (elkészült)

Ez a dokumentum a SmartHome_outdor_unit projekt funkcionális és műszaki követelményeit tartalmazza.
Kizárólag a PROJECT_BRIEF.md-ben ismert információkat tartalmaz. A még nem meghatározott adatokat **[NYITÓ KÉRDÉS]** jelölve jelöltem meg.

---

## 1. Projekt alapadatok

| Mező | Érték |
|------|-------|
| Projekt neve | SmartHome_outdor_unit |
| Projekt típusa | Hőmérséklet / páratartalom illetve egyéb hőmérsékleti szenzor adatok vezeték nélküli führen/küldése, megjelenítése |
| Hardverplatform | STM32F072CB |
| Fejlesztési környezet | KiCad 10.x, Cline, KiCad Agentic MCP |
| Cél | Modulárisan tervezett, dokumentált és gyártható elektronikai eszköz létrehozása |

---

## 2. Funkcionális követelmények

| ID | Követelmény | Forrás (PROJECT_BRIEF.md) | Megjegyzés |
|----|-------------|--------------------------|------------|
| FR-01 | Külső vezeték nélküli egység tervezése | 1.1 | |
| FR-02 | Hőmérséklet és páratartalom mérése | 2.4 | Szenzor: AM2322 |
| FR-03 | Hőmérséklet mérése (DS18B20) | 2.4 | Szenzor: DS18B20 |
| FR-04 | Valós idejű óra (RTC) működtetése | 2.4 | 32 768 Hz kvarc |
| FR-05 | RTC tartalék energiaellátása (backup elem) | 2.4 | SMD CR2023 vagy kisebb |
| FR-06 | E-ink kijelző vezérlése (SSD1680, 2.9", 296x128) | 2.3 | SPI interfész, 24P 0.5 mm szalagkábel csatlakozó |
| FR-07 | Vezeték nélküli kommunikáció (ESP8266EX vagy nRF24L01+) | 2.5 | Kiválasztás nyitott kérdés |
| FR-08 | UART kommunikáció | 2.5 | Vizsgálni kell, hogy kell-e |
| FR-09 | Bővíthetőség: maradék nem használt IO portok kivezetése tüskesorra | 2.5 | |
| FR-10 | Beállítógombok | 2.6 | |
| FR-11 | Reset gomb | 2.6 | |
| FR-12 | Állapotjelző LED | 2.6 | |
| FR-13 | USB csatlakozás (csak töltésre) | 2.6, 6.2 (MODUL 6) | |
| FR-14 | Akkumulátorcsatlakozó | 2.6 | |
| FR-15 | Programozói/debug csatlakozás (SWD) | 2.1, 2.6 | |

---

## 3. Műszaki követelmények

| ID | Követelmény | Érték / Megjegyzés |
|----|-------------|--------------------|
| TR-01 | Mikrokontroller típus | STM32F072CB |
| TR-02 | Mikrokontroller tokozás | LQFP48 |
| TR-03 | Belső órajel | 48 MHz |
| TR-04 | Programozás / hibakeresés | SWD |
| TR-05 | Elvárható perifériák | RCC, RTC (LSC, LSE, Cristal/Ceramic resonator), SWD, SPI1-2, I2C1, GPIO |
| TR-06 | Energiaforrás | Akkumulátor 3.6V / 5V-os telefont USB C táp |
| TR-07 | Elvárt üzemidő | Folyamatos, 1 hét/töltés |
| TR-08 | Töltés | USB C |
| TR-09 | Fogyasztásoptimalizálás | Kiemelt követelmény (nRF figyel, IRQ ébreszti hardvert) |
| TR-10 | Kijelző típusa | E-ink SSD1680 |
| TR-11 | Kijelző mérete | 2.9 inch |
| TR-12 | Kijelző felbontása | 296x128 |
| TR-13 | Szenzorok | AM2322, DS18B20 |
| TR-14 | RTC | Önálló valós idejű óra, 32 768 kvarc |
| TR-15 | RTC tartalék elem | SMD CR2023 vagy kisebb |
| TR-16 | Mechanikai doboz | EW029F2 |
| TR-17 | Maximális NYÁK-méret | EW029F2 |

---

## 4. Nem funkcionális követelmények

| ID | Követelmény | Forrás |
|----|-------------|--------|
| NF-01 | Megbízható és hosszú távon stabil működés | PROJECT_BRIEF.md 1.1 |
| NF-02 | Alacsony energiafogyasztás | PROJECT_BRIEF.md 1.1 |
| NF-03 | Egyszerű, átlátható áramköri kialakítás | PROJECT_BRIEF.md 1.1 |
| NF-04 | Könnyű továbbfejleszthetőség | PROJECT_BRIEF.md 1.1 |
| NF-05 | Gyárthatóság és javíthatóság | PROJECT_BRIEF.md 1.1 |
| NF-06 | Megfelelő műszaki dokumentáció | PROJECT_BRIEF.md 1.1 |

---

## 5. Nyitott kérdések (feloldandó információk)

Az alábbi adatokat a PROJECT_BRIEF.md nem határozta meg, és **[NYITÓ KÉRDÉS]**ként jelölöm őket:

1. **[NYITÓ KÉRDÉS]** Milyen tápfeszültségek szükségesek az egyes komponensekhez? (PROJECT_BRIEF.md 2.2: „a kiválasztott komponensek alapján meghatározandók”)
2. **[NYITÓ KÉRDÉS]** Milyen vezeték nélküli modul lesz kiválasztva: ESP8266EX vagy nRF24L01+? (PROJECT_BRIEF.md 2.5)
3. **[NYITÓ KÉRDÉS]** Szükséges-e ténylegesen UART kommunikáció? (PROJECT_BRIEF.md 2.5: „vizsgálni kell, hogy kell e”)
4. **[NYITÓ KÉRDÉS]** Pontos tápfeszültségek és vezérlőjelek az E-ink kijelzőhöz (adatlap alapján). (PROJECT_BRIEF.md 2.3)
5. **[NYITÓ KÉRDÉS]** Szenzorok pontos kommunikációs interfésze: UART / SPI / I2C / GPIO? (PROJECT_BRIEF.md 2.4)
6. **[NYITÓ KÉRDÉS]** RTC típusa és pontos adatlapja. (PROJECT_BRIEF.md 2.4 csak „32 768 kvarc”-ot említhet)
7. **[NYITÓ KÉRDÉS]** Pontos részletes doboz méretek (documents/EW029F2.pdf). (PROJECT_BRIEF.md 2.7)

---

## 6. Blokkoló információk (fejlesztésre hatással)

A következő információk **blokkolják** a további fejlesztés feldolgozását, amíg ki nem derülnek:

- **[BLOKOLÓ]** Vezeték nélküli modul típusa (ESP8266EX vs. nRF24L01+) – hatással van a COMMUNICATION modul tervezésére.
- **[BLOKOLÓ]** Tápfeszültségek az egyes komponensekhez – hatással van a POWER modul tervezésére.
- **[BLOKOLÓ]** Szenzorok pontos kommunikációs interfésze – hatással van a SENSORS_RTC modul tervezésére.
- **[BLOKOLÓ]** Mechanikai doboz pontos méretei (EW029F2.pdf) – hatással van a mechanikai tervezésre (FÁZIS 5).

---

*Dokumentum állapota: FÁZIS 1 – kezdeti verzió, a PROJECT_BRIEF.md alapján létrehozva.*
