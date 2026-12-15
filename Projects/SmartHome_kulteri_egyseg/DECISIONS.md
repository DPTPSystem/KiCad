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
