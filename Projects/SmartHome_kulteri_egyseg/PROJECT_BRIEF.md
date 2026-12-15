# HARDVERFEJLESZTÉSI PROJEKT – KÖZPONTI SPECIFIKÁCIÓ

## 1. Projekt alapadatai

**Projekt neve:** [SmartHome_outdor_unit]
**Projekt típusa:** [Hőmérséklet / pátartartalom illetve egyébb hőmérsékleti szenzor adatokat vezeték nélkül vesz/küld, megjelenít]  
**Hardverplatform:** [STM32F072CB]  
**Fejlesztési környezet:** KiCad 10.x, Cline, KiCad Agentic MCP  
**Cél:** Modulárisan tervezett, dokumentált és gyártható elektronikai eszköz létrehozása.

### 1.1. A projekt célja

A projekt célja egy [ESZKÖZ RÖVID LEÍRÁSA] megtervezése.

A fejlesztést önálló, jól elkülöníthető hardveres részegységekre kell bontani. Minden részegység külön tervezési és ellenőrzési folyamaton megy keresztül.

A fejlesztés során elsődleges szempontok:

- Megbízható és hosszú távon stabil működés.
- Alacsony energiafogyasztás.
- Egyszerű, átlátható áramköri kialakítás.
- Könnyű továbbfejleszthetőség.
- Gyárthatóság és javíthatóság.
- Megfelelő műszaki dokumentáció.

---

# 2. Rendszerszintű hardverspecifikáció

Az alábbi lista a teljes eszköz funkcionális felépítését határozza meg. Ez még nem alkatrészlista és nem kapcsolási rajz.

## 2.1. Mikrokontroller

- Típus: [MCU TÍPUSA]
- Tokozás: [MÉG NEM KIVÁLASZTOTT / KONKRÉT TÍPUS]
- Feladat: a teljes eszköz vezérlése.
- Elvárt perifériák: SPI, I2C, UART, GPIO.
- Programozás és hibakeresés: [SWD / EGYÉB]

## 2.2. Tápellátás

- Energiaforrás: [AKKUMULÁTOR / HÁLÓZATI TÁP]
- Elvárt üzemidő: [CÉL]
- Töltés: [KÖVETELMÉNY]
- Tápfeszültségek: a kiválasztott komponensek alapján meghatározandók.
- Fogyasztásoptimalizálás: kiemelt követelmény.

## 2.3. Kijelző

- Típus: [KIJELZŐ TÍPUSA]
- Interfész: [SPI / I2C / EGYÉB]
- Méret: [MÉRET]
- Felbontás: [FELBONTÁS]
- Tápellátás és vezérlőjelek: az adatlap alapján meghatározandók.

## 2.4. Szenzorok és valós idejű óra

- Szenzorok: [SENSOROK TÍPUSA]
- Kommunikáció: [I2C / SPI / GPIO]
- RTC: önálló valós idejű óra.
- Tartalék energiaellátás: külön backup elem vagy más megoldás.

## 2.5. Kommunikáció és bővíthetőség

- UART kommunikáció.
- [VEZETÉK NÉLKÜLI MODUL]
- Későbbi bővíthetőség biztosítása.
- A nem használt perifériák számára szükség esetén hozzáférhető csatlakozási pontok.

## 2.6. Kezelőszervek és csatlakozók

- Beállítógombok.
- Reset gomb.
- Állapotjelző LED.
- USB csatlakozás.
- Akkumulátorcsatlakozó.
- Programozói és debug csatlakozás.

## 2.7. Mechanikai követelmények

- Doboz: [DOBOZ TÍPUSA]
- Maximális NYÁK-méret: [MÉRETEK]
- Rögzítési pontok: [ADATOK]
- Kijelző és kezelőszervek pozíciója: [ADATOK]
- Csatlakozók hozzáférhetősége: [KÖVETELMÉNYEK]

A mechanikai tervezés csak a szükséges méretek és pozíciók rendelkezésre állása után kezdhető meg.

---

# 3. Projektstruktúra

A projektet az alábbi logikai felépítés szerint kell létrehozni.

```text
[PROJECT_NAME]/
│
├── PROJECT_BRIEF.md
├── REQUIREMENTS.md
├── ARCHITECTURE.md
├── DECISIONS.md
├── DEVELOPMENT_LOG.md
│
├── modules/
│   ├── MCU/
│   ├── POWER/
│   ├── DISPLAY/
│   ├── SENSORS_RTC/
│   ├── COMMUNICATION/
│   └── USER_INTERFACE/
│
├── hardware/
│   └── kicad/
│
├── references/
│   ├── datasheets/
│   ├── application_notes/
│   └── mechanical/
│
└── manufacturing/
```

### 3.1. Központi dokumentumok

- `PROJECT_BRIEF.md`: a projekt célja és általános keretei.
- `REQUIREMENTS.md`: funkcionális és műszaki követelmények.
- `ARCHITECTURE.md`: a teljes rendszer felépítése, interfészei és kapcsolatai.
- `DECISIONS.md`: jóváhagyott műszaki döntések és azok indoklása.
- `DEVELOPMENT_LOG.md`: a fejlesztés előrehaladása, elvégzett és függő feladatok.

### 3.2. Részegységek dokumentációja

Minden részegység saját mappát kap.

Az adott modulhoz csak a ténylegesen szükséges dokumentumokat kell létrehozni. Nem kell előre üres fájlokat gyártani.

Javasolt dokumentumok:

- `README.md`: a modul célja, működése és követelményei.
- `schematic_notes.md`: kapcsolástervezési megfontolások.
- `components.md`: kiválasztott alkatrészek és alternatívák.
- `validation.md`: ellenőrzési és tesztelési szempontok.

Ezek közül csak az aktuális feladathoz szükséges fájlok készüljenek el.

---

# 4. Hardveres részegységek – különálló tervezési feladatok

A következő modulok egymástól elkülönítve tervezendők.

## MODUL 1 – MCU ÉS ALAPMŰKÖDÉS

**Mappa:** `modules/MCU/`

Feladatkör:

- Mikrokontroller pontos típusának és tokozásának meghatározása.
- Tápellátási követelmények.
- Órajel-generálás.
- Reset áramkör.
- Boot konfiguráció.
- SWD vagy más programozói/debug interfész.
- Szükséges GPIO-k és perifériák kiosztása.
- A többi modul számára szükséges interfészek meghatározása.

Elvárt eredmény:

- Jóváhagyott MCU és tokozás.
- Dokumentált lábkiosztás.
- Önállóan értelmezhető kapcsolási rész.
- Ellenőrzött alapkapcsolás.

## MODUL 2 – TÁPELLÁTÁS

**Mappa:** `modules/POWER/`

Feladatkör:

- Akkumulátor típusának kiválasztása.
- Akkumulátor méretének és kapacitásának meghatározása.
- Töltőáramkör megtervezése.
- Feszültségszabályozás.
- Az egyes fogyasztók tápigényének meghatározása.
- Nyugalmi és aktív fogyasztás becslése.
- Várható üzemidő számítása.
- Védelem és biztonságos akkumulátorhasználat.

Elvárt eredmény:

- Jóváhagyott tápellátási architektúra.
- Kiválasztott fő komponensek.
- Feszültség- és áramigények dokumentálása.
- Ellenőrzött tápellátási kapcsolás.

## MODUL 3 – KIJELZŐ

**Mappa:** `modules/DISPLAY/`

Feladatkör:

- Kijelző pontos típusának azonosítása.
- Adatlap és gyártói dokumentáció feldolgozása.
- SPI vagy más kommunikációs interfész.
- Tápfeszültségek és logikai szintek.
- Vezérlőjelek.
- Reset és Busy jel kezelése.
- Szükséges felhúzó- és védőáramkörök.
- Csatlakozás az MCU-hoz.

Elvárt eredmény:

- Jóváhagyott kijelző és csatlakozási mód.
- Dokumentált lábkiosztás.
- Önálló kapcsolási rész.
- Ellenőrzött elektromos kompatibilitás.

## MODUL 4 – SZENZOROK ÉS RTC

**Mappa:** `modules/SENSORS_RTC/`

Feladatkör:

- Szenzorok pontos típusának és adatlapjának ellenőrzése.
- I2C kommunikáció.
- Felhúzóellenállások meghatározása.
- I2C címek ellenőrzése.
- RTC kiválasztása.
- RTC backup tápellátás.
- Tartalék elem kezelése.
- MCU-interfészek meghatározása.

Elvárt eredmény:

- Jóváhagyott szenzor- és RTC-megoldás.
- Dokumentált kommunikációs kapcsolatok.
- Önálló kapcsolási rész.
- Ellenőrzött elektromos kompatibilitás.

## MODUL 5 – KOMMUNIKÁCIÓ ÉS BŐVÍTHETŐSÉG

**Mappa:** `modules/COMMUNICATION/`

Feladatkör:

- UART interfész.
- Vezeték nélküli modul csatlakozási lehetősége.
- [nRF24L01+ / ESP / EGYÉB] kompatibilitás vizsgálata.
- Tápellátási igények.
- Jelszintek és interfészek ellenőrzése.
- Bővítőcsatlakozó kialakítása.
- Nem használt MCU-perifériák hozzáférhetősége.

Elvárt eredmény:

- Jóváhagyott interfészstruktúra.
- Dokumentált csatlakozási pontok.
- Önálló kapcsolási rész, ha szükséges.

## MODUL 6 – KEZELŐSZERVEK ÉS KÜLSŐ CSATLAKOZÓK

**Mappa:** `modules/USER_INTERFACE/`

Feladatkör:

- Beállítógombok.
- Reset gomb.
- Állapotjelző LED.
- USB csatlakozó.
- Akkumulátorcsatlakozó.
- Programozói/debug csatlakozó.
- ESD- és egyéb szükséges védelem.
- Külső csatlakozók elektromos és mechanikai kialakítása.

Elvárt eredmény:

- Jóváhagyott kezelőfelület.
- Dokumentált csatlakozók.
- Önálló kapcsolási rész.

---

# 5. Fejlesztési fázisok

A fejlesztés kizárólag az alábbi sorrendben történhet.

## FÁZIS 1 – PROJEKTALAP LÉTREHOZÁSA

- Projektmappák létrehozása.
- Központi dokumentumok létrehozása.
- A meglévő követelmények rögzítése.
- Hiányzó és tisztázandó információk megjelölése.

Ebben a fázisban még nem készül kapcsolási rajz, nem történik alkatrészválasztás és nem módosul a KiCad-terv.

## FÁZIS 2 – RENDSZERARCHITEKTÚRA

- A részegységek közötti kapcsolatok meghatározása.
- Tápfeszültségek és kommunikációs interfészek áttekintése.
- Erőforrások és MCU-perifériák előzetes kiosztása.
- Az esetleges ütközések és függőségek feltárása.

A fázis eredménye egy jóváhagyható rendszerarchitektúra.

## FÁZIS 3 – MODULÁRIS KAPCSOLÁSTERVEZÉS

A modulokat egyenként kell feldolgozni.

Minden modul esetében:

1. Követelmények áttekintése.
2. Adatlapok és dokumentáció ellenőrzése.
3. Fő komponensek és alternatívák bemutatása.
4. Műszaki javaslat és indoklás.
5. Felhasználói jóváhagyás.
6. Kapcsolási rész elkészítése.
7. Ellenőrzés és dokumentálás.
8. Modul lezárása.

Csak a lezárt és jóváhagyott modul után kezdhető el a következő.

## FÁZIS 4 – INTEGRÁCIÓ

- A modulok összekapcsolása.
- Hálózatnevek és interfészek egységesítése.
- Teljes kapcsolási rajz ellenőrzése.
- ERC-ellenőrzés.
- Hiányzó és hibás kapcsolatok javítása.
- Végleges kapcsolási rajz jóváhagyása.

## FÁZIS 5 – MECHANIKAI TERVEZÉS

Csak a doboz és a mechanikai követelmények rendelkezésre állása után:

- NYÁK-körvonal.
- Rögzítőfuratok.
- Kijelző pozíciója.
- Gombok és csatlakozók pozíciója.
- Alkatrészmagasságok és ütközések ellenőrzése.

## FÁZIS 6 – NYÁK-TERVEZÉS

- Alkatrészek elhelyezése.
- Táp- és földelési kialakítás.
- Jelvezetés.
- Rétegszám meghatározása.
- Tervezési szabályok ellenőrzése.
- DRC-ellenőrzés.
- Gyárthatósági ellenőrzés.

## FÁZIS 7 – GYÁRTÁSI DOKUMENTÁCIÓ

- Gerber fájlok.
- Fúrási fájlok.
- BOM.
- Pozíciófájlok.
- Gyártási és összeszerelési dokumentáció.

---

# 6. Cline működési szabályok

Ezek a szabályok a teljes fejlesztés során kötelezőek.

## 6.1. Moduláris munkavégzés

- Egyszerre kizárólag egy részegységen dolgozhatsz.
- Nem kezdhetsz el automatikusan másik modulon dolgozni.
- Nem tervezheted meg egyszerre a teljes kapcsolási rajzot.
- A központi dokumentumokat a jóváhagyott döntések alapján frissítheted.
- A modulok közötti függőségeket jelezheted, de nem oldhatod meg önállóan a másik modul módosításával.

## 6.2. Jóváhagyási folyamat

Minden új fő komponens kiválasztása előtt:

1. Mutasd be a javasolt alkatrészt.
2. Indokold a választást.
3. Sorold fel a lényeges elektromos paramétereket.
4. Jelezd az esetleges alternatívákat.
5. Várd meg a felhasználó jóváhagyását.

A passzív alkatrészek értékeit meghatározhatod műszaki számítás alapján, de azokat dokumentálnod és ellenőrizned kell.

Ne helyettesíts ismeretlen vagy nem elérhető alkatrészt önkényesen.

## 6.3. Adatlapok és alkatrészek

- Elsődlegesen gyártói adatlapokra támaszkodj.
- Ellenőrizd a tokozást és a pontos rendelési típust.
- Ellenőrizd az elektromos határértékeket.
- Ne használj feltételezett vagy nem ellenőrzött lábkiosztást.
- Ha egy szükséges adat nem áll rendelkezésre, jelöld hiányzó információként.

## 6.4. KiCad és MCP használata

- Csak az aktuális feladathoz szükséges MCP toolseteket használd.
- Ne töltsd be automatikusan az összes toolsetet.
- Ne listázd újra a teljes eszközkészletet, ha már rendelkezésre áll.
- A meglévő konfigurációt ne módosítsd külön jóváhagyás nélkül.
- Ne módosíts olyan KiCad-fájlt, amely nem része az aktuális feladatnak.
- Minden módosítás előtt ellenőrizd az érintett projektfájlokat.

## 6.5. Token- és erőforrás-hatékonyság

- Kerüld a teljes projekt ismételt elemzését.
- Ne olvasd be újra a már feldolgozott adatlapokat és dokumentumokat, ha azok tartalma rendelkezésre áll.
- Ne készíts felesleges dokumentációt.
- Ne végezz indokolatlan ellenőrzéseket.
- Csak az aktuális feladat megoldásához szükséges információkat dolgozd fel.
- A munkát rövid, ellenőrizhető lépésekben végezd.

## 6.6. Kommunikáció a felhasználóval

- Magyar nyelven kommunikálj.
- A műszaki azonosítókat, alkatrészneveket és toolneveket eredeti formában használd.
- Ha hiányzik egy blokkoló információ, egyszerre csak a legfontosabb kérdést tedd fel.
- Ne találgass.
- Ne hajts végre jóvá nem hagyott műszaki döntést.
- Minden munkafázis végén röviden foglald össze az eredményt és a következő szükséges lépést.

---

# 7. Aktuális feladat és állapot

**Aktuális fázis:** [FÁZIS]  
**Aktuális modul:** [MODUL]  
**Állapot:** [NEM KEZDŐDÖTT / FOLYAMATBAN / ELLENŐRZÉS / JÓVÁHAGYVA / LEZÁRVA]

A fejlesztés során mindig csak az itt megjelölt aktuális feladatot végezd el.

A következő modulra vagy fázisra kizárólag a felhasználó jóváhagyása után léphetsz tovább.