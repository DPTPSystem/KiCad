# USER_INTERFACE Modul – Kezelőszervek és csatlakozók

## 1. Jóváhagyott alkatrészek (D-14…D-20)

| Komponens | Típus | Indoklás |
|-----------|-------|----------|
| Beállítógombok | Mekánikus gombok | PROJECT_BRIEF.md 2.6: „Beállítógombok” |
| Reset gomb | Gomb (reset funkció) | PROJECT_BRIEF.md 2.6: „Reset gomb” |
| Állapotjelző LED | LED (0603 vagy SMD) | PROJECT_BRIEF.md 2.6: „Állapotjelző LED” |
| USB csatlakozó | Csak töltésre | PROJECT_BRIEF.md 2.6: „USB csatlakozás, csak töltésre” |
| Akkumulátorcsatlakozó | Akkumulátor olló / pin_header | PROJECT_BRIEF.md 2.6: „Akkumulátorcsatlakozó” |
| SWD csatlakozó 1x4-es pin | GND, SWCLK, SWDIO, VCC 3.3V | PROJECT_BRIEF.md 2.1: „SWD” |
| ESD védelem | ESD sáv / TVS díoxid | PROJECT_BRIEF.md 2.6: „ESD és egyéb szükséges védelem” |

---

## 2. Tervezett kapcsolati pontok (előzetes)

| MCU láb / Fejléc | Funkció | Megjegyzés |
|------------------|---------|------------|
| GPIO | Beállítógombok | Beállítás gombok olvasása |
| GPIO | Reset gomb | Reset sinalizálás |
| GPIO | LED anode/cathode | Állapotjelző LED vezérlés |
| SWDIO, SWCLK | Programozói/debug csatlakozó | Firmware frissítés / debug |
| GPIO | ESD sáv | ESD védelem |

---

## 3. Tervezett kapcsolási lépések (következő feladatok)

1. Gombok és LED kiosztása MCU GPIO-ra
2. SWD csatlakozó 1x4-es pin rendezés: GND, SWCLK, SWDIO, VCC 3.3V
3. USB csatlakozó bekötése (csak töltésre)
4. Akkumulátorcsatlakozó megtervezése
5. ESD védelem hozzáadása schemához

---

*Dokumentum állapota: FÁZIS 3 – USER_INTERFACE modul, alkatrészecutablek és kapcsolási pontok elkészítve.*