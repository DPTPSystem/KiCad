# Kültéri egység – E-Ink prototípus

## 1. Projekt célja

Egy kis méretű, akkumulátoros kültéri elektronikai egység fejlesztése STM32 mikrokontrollerrel.

Az eszköz vezeték nélküli kommunikációt, hőmérséklet- és páratartalom-mérést, valamint információk megjelenítését biztosítja egy 2,9 hüvelykes E-Ink kijelzőn.

A projekt elsődleges célja egy működőképes otthoni prototípus elkészítése és tesztelése.

## 2. Tervezett hardverelemek

| Komponens | Típus / specifikáció |
|---|---|
| Mikrokontroller | STM32F072CB – LQFP48 |
| Vezeték nélküli modul | nRF24L01+ |
| E-Ink kijelző | SSD1680 – 2,9", 296 × 128 |
| Hőmérséklet- és páratartalom-szenzor | AM2322 |
| Hőmérséklet-szenzor | DS18B20 |
| Feszültségstabilizátor | AMS1117 – 3.3V |
| Akkumulátor | Li-ion – 3.6V / 3.7V |
| Töltés | USB-C |
| RTC backup elem | CR2023 (pontos típus ellenőrizendő) |

## 3. Főbb tervezési szempontok

- Alacsony energiafogyasztás.
- Akkumulátoros működés.
- Vezeték nélküli adatkommunikáció.
- Kültéri használatra alkalmas kialakítás.
- Hőmérséklet- és páratartalom-mérés.
- Információk megjelenítése E-Ink kijelzőn.
- Egyszerű, kis méretű elektronikai kialakítás.

## 4. Fejlesztési környezet

- Kapcsolási rajz és NYÁK-tervezés: KiCad.
- Mikrokontroller: STM32F072CB.
- Firmware: C / STM32 HAL.
- Fejlesztési cél: működő prototípus.

## 5. Projekt állapota

A projekt hardverarchitektúrájának és kapcsolási rajzának kialakítása folyamatban van.

A NYÁK-tervezés a kapcsolási rajz elkészítése és ellenőrzése után következik.

## 6. Nyitott műszaki kérdések

- Akkumulátor pontos típusa és kapacitása.
- USB-C töltőáramkör kialakítása.
- RTC pontos típusa.
- Kültéri burkolat és mechanikai kialakítás.
- Antenna elhelyezése.
- Energiafogyasztás és várható üzemidő optimalizálása.
