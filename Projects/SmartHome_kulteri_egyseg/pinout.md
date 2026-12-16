#PinOut Configuration settings

Mcu Name: STM32F072CBTx
Mcu Package: LQFP48


48 lábú (LQFP48 / UFQFPN48) lábkiosztás


Láb	Név	Típus / Tűrés	Főbb funkciók (Alternatív és kiegészítő)
1	VBAT	Táp	RTC és backup regiszterek elemes tápellátása
2	PC13	I/O (TC)	GPIO, RTC_TAMP1, RTC_TS, RTC_OUT, WKUP2
3	PC14	I/O (TC)	GPIO, OSC32_IN (32,768 kHz kristály bemenet)
4	PC15	I/O (TC)	GPIO, OSC32_OUT (32,768 kHz kristály kimenet)
5	PF0	I/O (FT)	GPIO, OSC_IN (külső oszcillátor), CRS_SYNC
6	PF1	I/O (FT)	GPIO, OSC_OUT (külső oszcillátor)
7	NRST	RST	Eszköz Reset (aktív alacsony, belső felhúzóval)
8	VSSA	Táp	Analóg föld (GND)
9	VDDA	Táp	Analóg tápfeszültség (2,4 V – 3,6 V ADC-hez)
10	PA0	I/O (TTa)	ADC_IN0, USART2_CTS, TIM2_CH1_ETR, TSC_G1_IO1, WKUP1
11	PA1	I/O (TTa)	ADC_IN1, USART2_RTS, TIM2_CH2, TIM15_CH1N, TSC_G1_IO2
12	PA2	I/O (TTa)	ADC_IN2, USART2_TX, TIM2_CH3, TIM15_CH1, TSC_G1_IO3, WKUP4
13	PA3	I/O (TTa)	ADC_IN3, USART2_RX, TIM2_CH4, TIM15_CH2, TSC_G1_IO4
14	PA4	I/O (TTa)	ADC_IN4, DAC_OUT1, SPI1_NSS, I2S1_WS, USART2_CK, TIM14_CH1
15	PA5	I/O (TTa)	ADC_IN5, DAC_OUT2, SPI1_SCK, I2S1_CK, TIM2_CH1_ETR, CEC
16	PA6	I/O (TTa)	ADC_IN6, SPI1_MISO, I2S1_MCK, TIM3_CH1, TIM16_CH1, USART3_CTS
17	PA7	I/O (TTa)	ADC_IN7, SPI1_MOSI, I2S1_SD, TIM3_CH2, TIM14_CH1, TIM17_CH1
18	PB0	I/O (TTa)	ADC_IN8, TIM3_CH3, TIM1_CH2N, USART3_CK, TSC_G3_IO2
19	PB1	I/O (TTa)	ADC_IN9, TIM3_CH4, TIM14_CH1, TIM1_CH3N, USART3_RTS, TSC_G3_IO3
20	PB2	I/O (FT)	GPIO, TSC_G3_IO4
21	PB10	I/O (FTf)	I2C2_SCL, USART3_TX, SPI2_SCK, I2S2_CK, TIM2_CH3, CEC, TSC_SYNC
22	PB11	I/O (FTf)	I2C2_SDA, USART3_RX, TIM2_CH4, TSC_G6_IO1
23	VSS	Táp	Digitális föld (GND)
24	VDD	Táp	Digitális tápfeszültség (2,0 V – 3,6 V)
25	PB12	I/O (FT)	SPI2_NSS, I2S2_WS, TIM1_BKIN, USART3_CK, TSC_G6_IO2
26	PB13	I/O (FTf)	SPI2_SCK, I2S2_CK, I2C2_SCL, TIM1_CH1N, USART3_CTS, TSC_G6_IO3
27	PB14	I/O (FTf)	SPI2_MISO, I2S2_MCK, I2C2_SDA, TIM1_CH2N, TIM15_CH1, USART3_RTS
28	PB15	I/O (FT)	SPI2_MOSI, I2S2_SD, TIM1_CH3N, TIM15_CH2, TIM15_CH1N, RTC_REFIN
29	PA8	I/O (FT)	MCO ( órajel kimenet), USART1_CK, TIM1_CH1, CRS_SYNC
30	PA9	I/O (FT)	USART1_TX, TIM1_CH2, TIM15_BKIN, TSC_G4_IO1
31	PA10	I/O (FT)	USART1_RX, TIM1_CH3, TIM17_BKIN, TSC_G4_IO2
32	PA11	I/O (FT)	USB_DM, CAN_RX, USART1_CTS, TIM1_CH4, TSC_G4_IO3
33	PA12	I/O (FT)	USB_DP, CAN_TX, USART1_RTS, TIM1_ETR, TSC_G4_IO4
34	PA13	I/O (FT)	SWDIO (hibakeresés / programozás), IR_OUT, USB_OE
35	VSS	Táp	Digitális föld (GND)
36	VDDIO2	Táp	Független I/O táp (1,65 V – 3,6 V a PA8–PA15 lábakhoz)
37	PA14	I/O (FT)	SWCLK (hibakeresés / programozás), USART2_TX
38	PA15	I/O (FT)	SPI1_NSS, I2S1_WS, USART2_RX, USART4_RTS, TIM2_CH1_ETR
39	PB3	I/O (FT)	SPI1_SCK, I2S1_CK, TIM2_CH2, TSC_G5_IO1
40	PB4	I/O (FT)	SPI1_MISO, I2S1_MCK, TIM3_CH1, TIM17_BKIN, TSC_G5_IO2
41	PB5	I/O (FT)	SPI1_MOSI, I2S1_SD, I2C1_SMBA, TIM3_CH2, TIM16_BKIN
42	PB6	I/O (FTf)	I2C1_SCL, USART1_TX, TIM16_CH1N, TSC_G5_IO3
43	PB7	I/O (FTf)	I2C1_SDA, USART1_RX, USART4_CTS, TIM17_CH1N, TSC_G5_IO4
44	BOOT0	Bemenet	Boot memória kiválasztása (0: Flash, 1: System bootloader)
45	PB8	I/O (FTf)	I2C1_SCL, CAN_RX, TIM16_CH1, CEC, TSC_SYNC
46	PB9	I/O (FTf)	I2C1_SDA, CAN_TX, SPI2_NSS, I2S2_WS, TIM17_CH1, IR_OUT
47	VSS	Táp	Digitális föld (GND)
48	VDD	Táp	Digitális tápfeszültség (2,0 V – 3,6 V)

(UFQFPN48 tokozás esetén az IC alján található középső hővezető pad – Exposed Pad – a VSS-re / földre kötve funkcionál.)

Rövidítések és fontos tervezési tudnivalók

• FT / FTf: 5 V-tűrő digitális I/O lábak (az FTf emellett támogatja a gyors, 1 Mbit/s-os I2C Fast-mode Plus módot is).
• TTa / TC: Csak 3,3 V-tűrő lábak (nem kaphatnak 5 V-os jelet!).
• VDDIO2 (36-os láb): Külön tápfeszültséget biztosít a PA8–PA15 portoknak (pl. 1,8 V-os logikai illesztéshez), de ha nincs rá külön igény, egyszerűen össze kell kötni a fő VDD ággal.
• PC13–PC15: Csak korlátozott áramterhelhetőséggel (max. 3 mA) és alacsony kapcsolási frekvenciával (max. 2 MHz) használhatók kimenetként.
• PA4 és PB0 nem használhatóak hardveres chip selektént (NSS), a SPI kommunikáció software-en történik vagy 3-es vonalas módban fut.

**Nyitott GPIO lábak jövőbeli használatra tesztként:**
A következő lábak ki vannak védenek/jövőbeli használatra tesztként a fejlesztési floprocesszussal:
- PB0: Elérhető tesztpont (hardveres NSS kikapcsolt), jövőbeli használatra fenntartva
- PA4: Elérhető tesztpont (SPI1_NSS hardveres NSS kikapcsolt), jövőbeli használatra fenntartva
- MINDEN MOZGÁLKODÓ LÁB: Jövőbeli használatra fenntartva, rendelkezhet tesztpont-ként a fejlesztés során

**Megjegyzés:** A tesztpontok fizikai telepítése a PCB-terv során lehetséges, de a szoftveres konfiguráció (jelenlegi mód) nem váltja meg a lábak funkcióját.

Mehatározott bekötések:
PA3	GOMB
PC13 LED
PB3	ds18b20_3
PB4	ds18b20_4
PB5	ds18b20_5
PB8	ds18b20_6
PB12 ds18b20_1
PB13 ds18b20_2
PA4	ADC_IN4 Battery
PB6	I2C1_SCL
PB7	I2C1_SDA
PC14-OSC32_IN	RCC_OSC32_IN
PC15-OSC32_OUT	RCC_OSC32_OUT
PA5	SPI1_SCK
PA6	SPI1_MISO
PA7	SPI1_MOSI
PA8 nRF_IRQ
PA11 nRF_CSN
PB11 nRF_CE
PB10 SPI2_SCK
PB14 SPI2_MISO
PB15 SPI2_MOSI
PB0 EinkRST
PB1	EinkBUSY
PB2	EinkCD
PA13 SYS_SWDIO
PA14 SYS_SWCLK
PA9	 USART1_TX
PA10 USART1_RX
VBAT egyértelműen a backup elem pozitív fele
NRST reset gomb