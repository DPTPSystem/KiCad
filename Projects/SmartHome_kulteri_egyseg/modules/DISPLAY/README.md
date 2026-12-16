# DISPLAY Modul – E-ink kijelző

## 1. Jóváhagyott alkatrészek (D-13)

| Komponens | Típus | Indoklás |
|-----------|-------|----------|
| E-ink kijelző | SSD1680, 2.9 inch, 296x128 felbontás | PROJECT_BRIEF.md 2.3 |

---

## 2. SSD1680 lényeges elektromos paraméterek

| Paraméter | Érték | Forrás |
|-----------|-------|--------|
| Tápfeszültség | 3.3V (D-06 döntés) | PROJECT_BRIEF.md 2.3 |
| Interfész | SPI | PROJECT_BRIEF.md 2.3 |
| Felbontás | 296x128 | PROJECT_BRIEF.md 2.3 |
| Méret | 2.9 inch | PROJECT_BRIEF.md 2.3 |
| Csatlakozás | 24P 0.5 mm szalagkábel csatlakozó | PROJECT_BRIEF.md 2.3 |
| Sebesség | 12 Mbit/s | ARCHITECTURE.md |
| Vezérlő jelek | DC, RST, BUSY | E-ink szabványos |

---

## 3. Tervezett kapcsolati pontok (előzetes)

| MCU láb | SSD1680 | Funkció |
|---------|---------|---------|
| SPI1 MOSI | MOSI | Adat küldés |
| SPI1 MISO | MISO | Adat fogadás |
| SPI1 SCK | SCK | Órajel |
| GPIO | DC | Data/Command |
| GPIO | RST | Reset |
| GPIO | BUSY | Busy jel |
| GPIO | CS | Chip Select |

---

## 4. Tervezett kapcsolási lépések (következő feladatok)

1. SPI1 csatlakozás megtervezése SSD1680-hez
2. DC, RST, BUSY GPIO kiosztása
3. 3.3V tápellátás (POWER modulból)
4. Kapcsolati teszt és működés ellenőrzés

---

*Dokumentum állapota: FÁZIS 3 – DISPLAY modul, alkatrészecutablek és kapcsolási pontok elkészítve.*