# ARCHITECTURE – Rendszerarchitektúra

> **Státusz:** FÁZIS 1 – Projektalap létrehozása (ARCHITECTURE.md készitése, tartalma FÁZIS 2-ben lesz feltöltve)

Ez a dokumentum a teljes rendszer felépítését, interfészeit és kapcsolatait írja le.
Jelenleg (FÁZIS 1) csak a PROJECT_BRIEF.md-ből ismert adatokat tartalmazza.
A részegységek közötti kapcsolatokat és az előzetes erőforrás-kiosztást FÁZIS 2 – Rendszerarchitektúra során kerül meghatározásra.

---

## 1. Ismert hardveres részegységek (PROJECT_BRIEF.md alapján)

| Modul | Mappa | Fő cél |
|-------|-------|--------|
| MCU és alapműködés | `modules/MCU/` | Mikrokontroller (STM32F072CB, LQFP48) vezérlése, órajel, reset, SWD |
| Tápellátás | `modules/POWER/` | Akku 3.6V, USB-C töltés, feszültségszabályozás |
| Kijelző | `modules/DISPLAY/` | E-ink SSD1680, 2.9", 296x128, SPI |
| Szenzorok és RTC | `modules/SENSORS_RTC/` | AM2322, DS18B20, RTC 32 768 Hz, backup elem (CR2023) |
| Kommunikáció és bővíthetőség | `modules/COMMUNICATION/` | Vezeték nélküli modul (ESP8266EX / nRF24L01+), UART |
| Kezelőszervek és külső csatlakozók | `modules/USER_INTERFACE/` | Gombok, LED, USB, akku csatlakozó, SWD csatlakozó |

---

## 2. Ismert interfészek

| Interfész | Modulok | Megjegyzés |
|-----------|---------|------------|
| SPI1 / SPI2 | MCU, DISPLAY | Kijelző SPI-n |
| I2C1 | MCU, SENSORS_RTC | Szenzorok (AM2322, DS18B20) |
| SWD | MCU, USER_INTERFACE | Programozás / debug |
| GPIO | Minden modul | General purpose |
| RTC (LSC, LSE) | MCU, SENSORS_RTC | 32 768 Hz kvarc |
| UART | MCU, COMMUNICATION | Vizsgálni kell, hogy kell-e (PROJECT_BRIEF.md 2.5) |

---

## 3. Tápfeszültségek

| Táp | Forrás | Cél | Megjegyzés |
|-----|--------|-----|------------|
| Akku 3.6V | Akkumulátor | Fő tápforrás | [NYITÓ KÉRDÉS] Pontos feszültség- és áramigények |
| USB-C 5V | USB csatlakozó | Töltés | Csak töltésre (PROJECT_BRIEF.md 6.2 / MODUL 6) |
| RTC backup | SMD CR2023 | RTC tartalék | [NYITÓ KÉRDÉS] Pontos elem típusa és elhelyezése |

**[NYITÓ KÉRDÉS]** A kiválasztott komponensek alapján a tápfeszültségek meghatározandók (PROJECT_BRIEF.md 2.2).

---

## 4. Nyitott kérdések (architektúra szempontjából)

1. **[NYITÓ KÉRDÉS]** Vezeték nélküli modul típusa: ESP8266EX vagy nRF24L01+?
2. **[NYITÓ KÉRDÉS]** Szükséges-e UART kommunikáció?
3. **[NYITÓ KÉRDÉS]** Szenzorok pontos kommunikációs interfésze: I2C, SPI, UART vagy GPIO?
4. **[NYITÓ KÉRDÉS]** RTC típusa és kapcsolása az MCU-hoz.
5. **[NYITÓ KÉRDÉS]** E-ink kijelző tápfeszültségei és vezérlőjelei (adatlap alapján).
6. **[NYITÓ KÉRDÉS]** Minden modul tápigénye és fogyasztási becslése.

---

## 5. Blokkoló információk

- **[BLOKOLÓ]** Vezeték nélküli modul típusa – hatással van a COMMUNICATION modul interfészére és tápigényére.
- **[BLOKOLÓ]** Tápfeszültségek az egyes komponensekhez – hatással van a POWER modul tervezésére.
- **[BLOKOLÓ]** Szenzorok interfész típusa – hatással van a SENSORS_RTC modul tervezésére.

---

*Dokumentum állapota: FÁZIS 1 –只有 ismert adatokból, további részletek FÁZIS 2-ben.*
