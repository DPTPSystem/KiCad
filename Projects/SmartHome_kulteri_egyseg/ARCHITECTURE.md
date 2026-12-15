# ARCHITECTURE – Rendszerarchitektúra

> **Státusz:** FÁZIS 2 – Rendszerarchitektúra (elkészült, jóváhagyásra vár)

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
| Kommunikáció | `modules/COMMUNICATION/` | nRF24L01+ vezeték nélküli, UART tüskesorra |
| Kezelőszervek és külső csatlakozók | `modules/USER_INTERFACE/` | Gombok, LED, USB, akku csatlakozó, SWD csatlakozó |

---

## 2. Ismert interfészek

| Interfész | Modulok | Megjegyzés |
|-----------|---------|------------|
| SPI1 | MCU, DISPLAY | E-ink kijelző, 12 Mbits/s |
| SPI2 | MCU, COMMUNICATION | nRF24L01+, 750 Kbits/s |
| I2C1 | MCU, SENSORS_RTC | AM2322 Szenzor, 4.7 kΩ felhúzó 3.3V-ra |
| SWD | MCU, USER_INTERFACE | Programozás / debug |
| GPIO | Minden modul | General purpose |
| RTC (LSE) | MCU, SENSORS_RTC | 32 768 Hz külső kristály |
| UART | MCU, COMMUNICATION | Dedikált RX, TX lábakra kivezetve |

---

## 3. Tápfeszültségek

| Táp | Forrás | Cél | Megjegyzés |
|-----|--------|-----|------------|
| Akku 3.6V | Akkumulátor | Fő tápforrás | Áramigények a komponensek alapján meg kell határozni |
| USB-C 5V | USB csatlakozó | Töltés | Csak töltésre (PROJECT_BRIEF.md 6.2 / MODUL 6) |
| RTC backup | SMD CR2023 | RTC tartalék | 3.3V tápfeszültség, CR2023 backup elem |
| 3.3V szabályozó | AMS1117 3.3V LDO (SOT-223) | Minden komponens | 3.3V minden Komponenshez |

**[NYITÓ KÉRDÉS]** 3.3V szabályozó típusa: AMS1117 3.3V LDO SOT-223 (félreismertető? Igen, AMS1117 3.3V LDO SOT-223).

---

## 4. Nyitott kérdések (architektúra szempontjából)

1. **[NYITÓ KÉRDÉS]** AM2322 I2C címe: adatlap alapján meg kell determiningelni.
2. **[NYITÓ KÉRDÉS]** Akku feszültségfigyelés ADC bemeneten: pontos IO kiosztás szükséges.

---

## 5. Blokkoló információk

- Nincs (minden blokkoló információ feloldva a FÁZIS 1-ben)

---

*Dokumentum állapota: FÁZIS 2 – Rendszerarchitektúra (elkészült, jóváhagyásra vár)*
