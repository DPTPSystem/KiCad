# Outdoor degrees and humidity unit 2026
* DPTP System - Outdoor degrees and humidity unit 2026
* title:		main program, Smart display
* autor:		DPTP System - Tóth Péter
* project:		STM32F072CB + 2.9" E-Paper
* pcb created:	2026-12-18
* email:		don_peter[kukac]freemail[pont]hu
* device:		Special adapter and develop device
* platform:		STM32CubeMX 6.4, STM32CubeIDE 1.14.1, C Code
* mcu:		    STM32F072CBT6, ARM Cortex-M0, 48 MHz, 16 KB SRAM, 128 KB Flash (124 KB firmware, 4 KB adatok)
* AI-assisted development: GitHub + Clien
* AI model: Ha találok megfelelőt, mert a Nemoton 3.5 semmire nem való

# Figyelmeztetés
Az itt közölt adatok, kódok és fejlesztési utmutatók csak tájékoztató jellegűek, főként saját magamnak szántam, felelősséget és garanciát értük nem vállalok.

## 1. Projekt célja
Egy kis méretű, akkumulátoros kültéri elektronikai egység fejlesztése STM32 mikrokontrollerrel. Az eszköz vezeték nélküli kommunikációt, hőmérséklet- és páratartalom-mérést, valamint információk megjelenítését biztosítja egy 2,9 hüvelykes E-Ink kijelzőn. A projekt elsődleges célja egy működőképes otthoni elektronika prototípus elkészítése és tesztelése. 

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
