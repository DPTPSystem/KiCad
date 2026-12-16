# COMMUNICATION Modul – Vezeték nélküli kommunikáció és UART

## 1. Jóváhagyott alkatrészek (D-11, D-12)

| Komponens | Típus | Indoklás |
|-----------|-------|----------|
| Vezeték nélküli modul | nRF24L01+ | D-11 döntés: felhasználó jóváhagyása, PROJECT_BRIEF.md 2.5 |
| UART interfész | Dedikált MCU GPIO lábakra (TX, RX) | D-12 döntés: felhasználó döntése, PROJECT_BRIEF.md 2.5 |

---

## 2. nRF24L01+ lényeges elektromos paraméterek

| Paraméter | Érték | Forrás |
|-----------|-------|--------|
| Tápfeszültség | 1.9 – 3.6V | nRF24L01+ adatlap |
| Logikai szintek | 3.3V kompatibilis | nRF24L01+ adatlap |
| Fogyasztás RX | ~12-14 mA | nRF24L01+ adatlap |
| Fogyasztás TX | ~11-13 mA | nRF24L01+ adatlap |
| Fogyasztás Power Down | ~900 nA | nRF24L01+ adatlap |
| Adatsebesség | 250 Kbps / 1 Mbps / 2 Mbps | nRF24L01+ adatlap |
| Interfész | SPI | nRF24L01+ adatlap |
| Vezérlő jelek | CE, CSN, IRQ | nRF24L01+ adatlap |

---

## 3. Tervezett kapcsolati pontok (előzetes)

| MCU láb | nRF24L01+ | Funkció |
|---------|-----------|---------|
| SPI2 MOSI | MOSI | Adat küldés |
| SPI2 MISO | MISO | Adat fogadás |
| SPI2 SCK | SCK | Órajel |
| GPIO | CE | Chip Enable |
| GPIO | CSN | Chip Select Not |
| GPIO | IRQ | Interrupt |
| GPIO | UART TX | Vezetékes kommunikáció (tüskesor) |
| GPIO | UART RX | Vezetékes kommunikáció (tüskesor) |

---

## 4. Tervezett kapcsolási lépések (következő feladatok)

1. nRF24L01+ SPI2 kapcsolás megtervezése
2. CE, CSN, IRQ GPIO kiosztása
3. UART TX/RX dedikált GABA kiosztása
4. Tápellátás (3.3V, POWER modulból)
5. Kapcsolási teszt és ellenőrzés

---

*Dokumentum állapota: FÁZIS 3 – COMMUNICATION modul, alkatrészecutablek és kapcsolási pontok elkészítve.*