# DEVELOPMENT_LOG – Fejlesztési napló

> **Státusz:** FÁZIS 3 – Moduláris kapcsolástervezés (MODUL 2 – POWER, folyamatban)

Ez a dokumentum a fejlesztés előrehaladását, elvégzett és függő feladatokat nyomon követ.

---

## 1. Aktuális állapot

| Mező | Érték |
|------|-------|
| Aktuális fázis | FÁZIS 1 – Projektalap létrehozása |
| Aktuális modul | — (egyetlen modulra sem kezdődött még a munka) |
| Állapot | FOLYAMATBAN |

---

## 2. Elvégzett feladatok

| # | Feladat | Dátum | Megjegyzés |
|---|---------|-------|------------|
| 1 | PROJECT_BRIEF.md átolvasása és elemzése | — | A projekt alap dokumentuma |
| 2 | REQUIREMENTS.md létrehozása a PROJECT_BRIEF.md alapján | — | Funkcionális és műszaki követelmények |
| 3 | ARCHITECTURE.md létrehozása (ismert adatokkal) | — | Részegységek, interfészek, tápfeszültségek |
| 4 | DECISIONS.md létrehozása (üres, folyamatban lévő döntések) | — | Még nincs jóváhagyott döntés |
| 5 | DEVELOPMENT_LOG.md létrehozása | — | Ez a dokumentum |
| 6 | Projektmappa szerkezetének létrehozása | — | Lásd alább |
| 7 | Vezeték nélküli modul típusa megerősítése: nRF24L01+ | — | Felhasználó jóváhagyása |
| 8 | Tápfeszültségek meghatározása: 3.3V minden komponenshez | — | Felhasználó döntése |
| 9 | Szenzorok interfész típusa: AM2322 = I2C, DS18B20 = IO lábra | — | Felhasználó döntése |
| 10 | Mechanikai doboz méretei elérhetők: documents/EW029F2.pdf | — | Felhasználó megerősítése |
| 11 | UART Kommunikáció megerősítése: Igen, kivezetés tüskesorra | — | Felhasználó döntése |
| 12 | RTC típusa megerősítése: külső 32 768 kHz kristály, CR2023 backup elem | — | Felhasználó döntése |
| 14 | POWER modul alkatrészecutablek megerősítése (D-07…D-10) | — | Felhasználó elfogadta |

---

## 3. Projektmappa szerkezet

```
SmartHome_kulteri_egyseg/
├── PROJECT_BRIEF.md
├── REQUIREMENTS.md
├── ARCHITECTURE.md
├── DECISIONS.md
├── DEVELOPMENT_LOG.md
├── modules/
│   ├── MCU/
│   ├── POWER/
│   ├── DISPLAY/
│   ├── SENSORS_RTC/
│   ├── COMMUNICATION/
│   └── USER_INTERFACE/
├── hardware/
│   └── kicad/
├── references/
│   ├── datasheets/
│   ├── application_notes/
│   └── mechanical/
├── manufacturing/
└── documents/
```

---

## 4. Függő feladatok (következő lépések)

| # | Feladat | Prioritás | Megjegyzés |
|---|---------|-----------|------------|
| 1 | Akkumulátor kapacitásának meghatározása (1 hét/töltés) | Magas | POWER modul |
| 2 | Töltőáramkör megtervezése | Magas | POWER modul |
| 3 | Feszültségszabályozás (AMS1117 3.3V) | Magas | POWER modul |
| 4 | Egyéni fogyasztók tápigényének meghatározása | Magas | POWER modul |
| 5 | Nyugalmi és aktív fogyasztás becslése | Magas | POWER modul |
| 6 | Várható üzemidő számítása | Magas | POWER modul |
| 7 | Védelem és biztonságos akkumulátorhasználat | Magas | POWER modul |
| 8 | FÁZIS 3 – POWER modul lezárása | Közepes | Ellenőrzés és dokumentálás után |
| 9 | FÁZIS 3 – Következő modul kiválasztása | Közepes | Csak POWER lezárása után |

---

## 5. Naplóbejegyzések

| Dátum | Fázis | Esemény |
|-------|-------|---------|
| — | FÁZIS 1 | Projektalap létrehozása elkezdve: mappák és központi dokumentumok |
| — | FÁZIS 1 | REQUIREMENTS.md feltöltve a PROJECT_BRIEF.md ismert adataival |
| — | FÁZIS 1 | ARCHITECTURE.md feltöltve (ismert részegységek, interfészek) |
| — | FÁZIS 1 | DECISIONS.md létrehozva (még nincs jóváhagyott döntés) |
| — | FÁZIS 1 | DEVELOPMENT_LOG.md létrehozva |
| — | FÁZIS 1 | D-01 döntés megerősítve: nRF24L01+ (felhasználó döntése) |
| — | FÁZIS 1 | D-02 döntés megerősítve: Tápfeszültségek 3.3V (felhasználó döntése) |
| — | FÁZIS 1 | D-03 döntés megerősítve: AM2322 = I2C, DS18B20 = IO lábra (felhasználó döntése) |
| — | FÁZIS 1 | Mechanikai doboz méretei elérhetők: documents/EW029F2.pdf (felhasználó megerősítése) |
| — | FÁZIS 1 | D-04 döntés megerősítve: UART Igen, kivezetés tüskesorra (felhasználó döntése) |
| — | FÁZIS 1 | D-05 döntés megerősítve: külső 32 768 kHz kristály, CR2023 backup elem (felhasználó döntése) |
| — | FÁZIS 1 | D-06 döntés megerősítve: E-ink kijelző 3.3V tápfeszültség, vezérlők is (felhasználó döntése) |
| — | FÁZIS 3 | POWER modul alkatrészecutablek megerősítése: D-07…D-10 (felhasználó elfogadta) |

---

*Dokumentum állapota: FÁZIS 3 – POWER modul tervezése folyamatban (D-07…D-10 jóváhagyva)*
