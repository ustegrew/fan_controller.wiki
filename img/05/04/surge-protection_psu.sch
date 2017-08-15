EESchema Schematic File Version 2
LIBS:74xgxx
LIBS:74xx
LIBS:ac-dc
LIBS:actel
LIBS:adc-dac
LIBS:allegro
LIBS:Altera
LIBS:analog_devices
LIBS:analog_switches
LIBS:atmel
LIBS:audio
LIBS:battery_management
LIBS:bbd
LIBS:bosch
LIBS:brooktre
LIBS:cmos4000
LIBS:cmos_ieee
LIBS:conn
LIBS:contrib
LIBS:cypress
LIBS:dc-dc
LIBS:device
LIBS:digital-audio
LIBS:diode
LIBS:display
LIBS:dsp
LIBS:elec-unifil
LIBS:ESD_Protection
LIBS:ftdi
LIBS:gennum
LIBS:graphic
LIBS:hc11
LIBS:intel
LIBS:interface
LIBS:ir
LIBS:Lattice
LIBS:leds
LIBS:linear
LIBS:logo
LIBS:maxim
LIBS:mechanical
LIBS:memory
LIBS:microchip
LIBS:microchip_dspic33dsc
LIBS:microchip_pic10mcu
LIBS:microchip_pic12mcu
LIBS:microchip_pic16mcu
LIBS:microchip_pic18mcu
LIBS:microchip_pic24mcu
LIBS:microchip_pic32mcu
LIBS:microcontrollers
LIBS:modules
LIBS:motor_drivers
LIBS:motorola
LIBS:motors
LIBS:msp430
LIBS:nordicsemi
LIBS:nxp
LIBS:nxp_armmcu
LIBS:onsemi
LIBS:opto
LIBS:Oscillators
LIBS:philips
LIBS:power
LIBS:powerint
LIBS:Power_Management
LIBS:pspice
LIBS:references
LIBS:regul
LIBS:relays
LIBS:rfcom
LIBS:sensors
LIBS:silabs
LIBS:siliconi
LIBS:stm8
LIBS:stm32
LIBS:supertex
LIBS:switches
LIBS:texas
LIBS:transf
LIBS:transistors
LIBS:triac_thyristor
LIBS:ttl_ieee
LIBS:valves
LIBS:video
LIBS:wiznet
LIBS:Worldsemi
LIBS:Xicor
LIBS:xilinx
LIBS:zetex
LIBS:Zilog
LIBS:surge_protect
EELAYER 25 0
EELAYER END
$Descr A4 11693 8268
encoding utf-8
Sheet 1 1
Title ""
Date ""
Rev ""
Comp ""
Comment1 ""
Comment2 ""
Comment3 ""
Comment4 ""
$EndDescr
$Comp
L TRANSF3 TR?
U 1 1 5992C6DE
P 6120 3910
F 0 "TR?" H 6120 3560 50  0001 C CNN
F 1 "~" H 6120 3560 50  0000 C CNN
F 2 "" H 6120 3910 50  0001 C CNN
F 3 "" H 6120 3910 50  0001 C CNN
	1    6120 3910
	1    0    0    -1  
$EndComp
$Comp
L Varistor RV?
U 1 1 5992C7D9
P 5160 3910
F 0 "RV?" V 5285 3910 50  0001 C CNN
F 1 "275VAC" V 4960 3910 50  0000 C CNN
F 2 "" V 5090 3910 50  0001 C CNN
F 3 "" H 5160 3910 50  0001 C CNN
	1    5160 3910
	-1   0    0    -1  
$EndComp
$Comp
L Fuse F?
U 1 1 5992C80C
P 3680 2990
F 0 "F?" V 3760 2990 50  0001 C CNN
F 1 "2.5AT" V 3605 2990 50  0000 C CNN
F 2 "" V 3610 2990 50  0001 C CNN
F 3 "" H 3680 2990 50  0001 C CNN
	1    3680 2990
	0    -1   -1   0   
$EndComp
$Comp
L Earth #PWR?
U 1 1 5992DBB7
P 2440 5210
F 0 "#PWR?" H 2440 4960 50  0001 C CNN
F 1 "Earth" H 2440 5060 50  0001 C CNN
F 2 "" H 2440 5210 50  0001 C CNN
F 3 "" H 2440 5210 50  0001 C CNN
	1    2440 5210
	1    0    0    -1  
$EndComp
Text Notes 4890 4330 0    59   ~ 0
e.g. Littelfuse\nV20H275P
Text Notes 1400 3850 0    60   ~ 0
L
Text Notes 1400 4260 0    60   ~ 0
E
Text Notes 1400 4050 0    60   ~ 0
N
$Comp
L CONN_01X03_MALE J?
U 1 1 5992FE34
P 1620 4010
F 0 "J?" H 1620 4285 50  0001 C CNN
F 1 "~" H 1645 3735 50  0000 C CNN
F 2 "" H 1620 4210 50  0001 C CNN
F 3 "" H 1620 4210 50  0001 C CNN
	1    1620 4010
	1    0    0    -1  
$EndComp
$Comp
L CONN_01X02_FEMALE J?
U 1 1 5993109A
P 4830 3910
F 0 "J?" H 4830 4110 50  0001 C CNN
F 1 "CONN_01X02_FEMALE" H 4905 3710 50  0001 C CNN
F 2 "" H 4830 4010 50  0001 C CNN
F 3 "" H 4830 4010 50  0001 C CNN
	1    4830 3910
	-1   0    0    -1  
$EndComp
$Comp
L CONN_01X02_MALE J?
U 1 1 59931260
P 4590 3910
F 0 "J?" H 4590 4085 50  0001 C CNN
F 1 "CONN_01X02_MALE" H 4590 3710 50  0001 C CNN
F 2 "" H 4590 4010 50  0001 C CNN
F 3 "" H 4590 4010 50  0001 C CNN
	1    4590 3910
	-1   0    0    -1  
$EndComp
$Comp
L D_TVS D?
U 1 1 59933385
P 7800 3460
F 0 "D?" H 7800 3560 50  0001 C CNN
F 1 "24V" H 7800 3360 50  0000 C CNN
F 2 "" H 7800 3460 50  0001 C CNN
F 3 "" H 7800 3460 50  0001 C CNN
	1    7800 3460
	0    -1   1    0   
$EndComp
$Comp
L D_TVS D?
U 1 1 599333F8
P 7800 4360
F 0 "D?" H 7800 4460 50  0001 C CNN
F 1 "24V" H 7800 4260 50  0000 C CNN
F 2 "" H 7800 4360 50  0001 C CNN
F 3 "" H 7800 4360 50  0001 C CNN
	1    7800 4360
	0    -1   1    0   
$EndComp
$Comp
L Fuse F?
U 1 1 5993370B
P 6860 2990
F 0 "F?" V 6940 2990 50  0001 C CNN
F 1 "1AT" V 6785 2990 50  0000 C CNN
F 2 "" V 6790 2990 50  0001 C CNN
F 3 "" H 6860 2990 50  0001 C CNN
	1    6860 2990
	0    -1   -1   0   
$EndComp
$Comp
L Fuse F?
U 1 1 59933750
P 6860 4880
F 0 "F?" V 6940 4880 50  0001 C CNN
F 1 "1AT" V 6785 4880 50  0000 C CNN
F 2 "" V 6790 4880 50  0001 C CNN
F 3 "" H 6860 4880 50  0001 C CNN
	1    6860 4880
	0    -1   -1   0   
$EndComp
$Comp
L GND #PWR?
U 1 1 59933B8B
P 9000 3990
F 0 "#PWR?" H 9000 3740 50  0001 C CNN
F 1 "GND" H 9000 3840 50  0000 C CNN
F 2 "" H 9000 3990 50  0001 C CNN
F 3 "" H 9000 3990 50  0001 C CNN
	1    9000 3990
	1    0    0    -1  
$EndComp
Text Notes 5700 3950 0    60   ~ 0
240VAC
Text Notes 6220 3750 0    60   ~ 0
15VAC
Text Notes 6220 4150 0    60   ~ 0
15VAC
Wire Wire Line
	1920 4210 2440 4210
Wire Wire Line
	2440 4210 2440 5210
Wire Notes Line
	4890 3690 5460 3690
Wire Notes Line
	5460 3690 5460 4130
Wire Notes Line
	5460 4130 4890 4130
Wire Notes Line
	4890 4130 4890 3690
Wire Wire Line
	4930 3810 5020 3810
Wire Wire Line
	5020 3810 5020 3720
Wire Wire Line
	5020 3720 5160 3720
Wire Wire Line
	5160 3720 5160 3760
Wire Wire Line
	4930 4010 5020 4010
Wire Wire Line
	5020 4010 5020 4100
Wire Wire Line
	5020 4100 5160 4100
Wire Wire Line
	5160 4100 5160 4060
Wire Wire Line
	1920 3810 3080 3810
Wire Wire Line
	3080 3810 3080 2990
Wire Wire Line
	3080 2990 3530 2990
Wire Wire Line
	1920 4010 3080 4010
Wire Wire Line
	3080 4010 3080 4880
Wire Wire Line
	3080 4880 4290 4880
Wire Wire Line
	4290 4880 5800 4880
Wire Wire Line
	3830 2990 4290 2990
Wire Wire Line
	4290 2990 5800 2990
Wire Wire Line
	4290 2990 4290 3810
Wire Wire Line
	5920 3610 5800 3610
Wire Wire Line
	5800 3610 5800 2990
Wire Wire Line
	5920 4210 5800 4210
Wire Wire Line
	5800 4210 5800 4880
Wire Wire Line
	4290 4010 4290 4880
Connection ~ 4290 4880
Wire Wire Line
	7800 3610 7800 3910
Wire Wire Line
	7800 3910 7800 4210
Wire Wire Line
	6320 3810 6320 3910
Wire Wire Line
	6320 3910 6320 4010
Connection ~ 7800 3910
Connection ~ 6320 3910
Connection ~ 4290 2990
Wire Wire Line
	6710 2990 6490 2990
Wire Wire Line
	6490 2990 6490 3610
Wire Wire Line
	6490 3610 6320 3610
Wire Wire Line
	6320 4210 6490 4210
Wire Wire Line
	6490 4210 6490 4880
Wire Wire Line
	6490 4880 6710 4880
Wire Wire Line
	7010 2990 7430 2990
Wire Wire Line
	7430 2990 7800 2990
Wire Wire Line
	7800 2990 9000 2990
Wire Wire Line
	7800 2990 7800 3310
Wire Wire Line
	7010 4880 7430 4880
Wire Wire Line
	7430 4880 7800 4880
Wire Wire Line
	7800 4880 9000 4880
Wire Wire Line
	7800 4880 7800 4510
Connection ~ 7800 2990
Connection ~ 7800 4880
Wire Wire Line
	6320 3910 7430 3910
Wire Wire Line
	7430 3910 7800 3910
Wire Wire Line
	7800 3910 9000 3910
Wire Wire Line
	9000 3910 9000 3990
Text Notes 8000 3500 0    59   ~ 0
e.g. 1.5CE24CA
Text Notes 8000 4390 0    59   ~ 0
e.g. 1.5CE24CA
Text Notes 9050 3020 0    60   ~ 0
+15V supply
Text Notes 9050 4910 0    60   ~ 0
-15V supply
$Comp
L C C?
U 1 1 59934385
P 7430 3460
F 0 "C?" H 7455 3560 50  0001 L CNN
F 1 "C" H 7190 3340 50  0001 L CNN
F 2 "" H 7468 3310 50  0001 C CNN
F 3 "" H 7430 3460 50  0001 C CNN
	1    7430 3460
	1    0    0    -1  
$EndComp
$Comp
L C C?
U 1 1 599343B6
P 7430 4360
F 0 "C?" H 7455 4460 50  0000 L CNN
F 1 "C" H 7455 4260 50  0000 L CNN
F 2 "" H 7468 4210 50  0001 C CNN
F 3 "" H 7430 4360 50  0001 C CNN
	1    7430 4360
	1    0    0    -1  
$EndComp
Wire Wire Line
	7430 3310 7430 2990
Connection ~ 7430 2990
Wire Wire Line
	7430 3610 7430 3910
Wire Wire Line
	7430 3910 7430 4210
Connection ~ 7430 3910
Wire Wire Line
	7430 4510 7430 4880
Connection ~ 7430 4880
Text Notes 7310 3580 2    59   ~ 0
e.g.\n68nF /\n250VDC
Text Notes 7310 4480 2    59   ~ 0
e.g.\n68nF /\n250VDC
Text Notes 3840 2630 0    118  ~ 0
Primary side
Text Notes 6870 2630 0    118  ~ 0
Secondary side
Wire Notes Line
	6120 2340 6120 3520
Wire Notes Line
	6120 4340 6120 5390
$EndSCHEMATC
