# SENSORS_RTC Modul – Szénzerek és Valós idejű Óra

## 1. Jóváhagyott alkatrészek (D-21..D-25)

| Komponens | Típus | Indoklás |
|-----------|-------|----------|
| AM2322 szenzor | I2C interfész, alapértelmezett cím: 0x5C | PROJECT_BRIEF.md 2.4 |
| DS18B20 hőmérséklet-szensor | 1-Wire / GPIO interfész | PROJECT_BRIEF.md 2.4 |
| RTC kristály | Külső 32.768 kHz kristály, MCU mellett helyezendő | PROJECT_BRIEF.md 2.4 |
| CR2023 backup elem | -20°C – +60°C működési tartomány | Adatlap ellenőrzése |

---

## 2. I2C kommunikáció (AM2322)

| Paraméter | Érték | Megjegyzés |
|-----------|-------|------------|
| I2C címe | 0x5C (alapértelmezett) | Alapértelmezett cím, adatlap ellenőrzése |
| Függő resistorok | 4.7 kΩ 3.3V-ra | MCU oldalon szerepelnek |
| Kommunikáció | I2C | 2-es sáv (SDA, SCL) |

---

## 3. DS18B20 hőmérséklet mérés

| Paraméter | Érték | Megjegyzés |
|-----------|-------|------------|
| Horgáskodás | MCU oldali 3.3V tárolék, 3 vezetékes mód | Parazita üzemmód nem használjuk |
| Függő resistor | 4.7 kΩ (pull-up) | MCU oldalon, I2C lineakon mellett |
| Pontosság | ±0.5°C (-10°C to +85°C) | Adatlap alapján |

---

## 4. RTC kristály és CR2023 backup

| Paraméter | Érték | Megjegyzés |
|-----------|-------|------------|
| Kristály frekvencia | 32.768 kHz | Külső kristály |
| Elhelyezetés | MCU mellett, SENSORS_RTC modulon | PROJECT_BRIEF.md 2.4: „önálló valós idejű óra” |
| Backup elem | CR2023 | -20°C – +60°C működési tartomány |
| Power-down fogyasztás | ~1-2 µA | Üzemmód függően |

---

## 5. Tervezett kapcsolási pontok (előzetes)

| MCU láb / Fejléc | Funkció | Megjegyzés |
|------------------|---------|------------|
| GPIO (I2C1) | AM2322 SDA, SCL | I2C kommunikáció |
| GPIO (1-Wire) | DS18B20 adatvitel | 1-Wire protokoll |
| LSE (32.768 kHz) | RTC óramódul | Külső kristály bemenet |

---

## 6. Tervezett kapcsolási lépések (következő feladatok)

1. I2C pulls-up beállítása MCU oldalon (4.7 kΩ 3.3V-ra)
2. AM2322 cím ellenőrzése és tesztelése
3. DS18B20 horgáskodás beállítása és tesztelése
4. RTC kristály és CR2023 berakása a modulra
5. RTC funkció tesztelése (állámszórással, napfrissítéssel)

---

*Dokumentum állapota: FÁZIS 3 – SENSORS_RTC modul, alkatrészecutablek és kapcsolási pontok elkészítve.*