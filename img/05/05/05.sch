EESchema Schematic File Version 2
LIBS:power
LIBS:device
LIBS:transistors
LIBS:conn
LIBS:linear
LIBS:regul
LIBS:74xx
LIBS:cmos4000
LIBS:adc-dac
LIBS:memory
LIBS:xilinx
LIBS:microcontrollers
LIBS:dsp
LIBS:microchip
LIBS:analog_switches
LIBS:motorola
LIBS:texas
LIBS:intel
LIBS:audio
LIBS:interface
LIBS:digital-audio
LIBS:philips
LIBS:display
LIBS:cypress
LIBS:siliconi
LIBS:opto
LIBS:atmel
LIBS:contrib
LIBS:valves
LIBS:surge-protection_psu-cache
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
L D_TVS D?
U 1 1 59933385
P 5760 3950
F 0 "D?" H 5760 4050 50  0001 C CNN
F 1 "<= 30V" H 5760 4070 50  0000 C CNN
F 2 "" H 5760 3950 50  0001 C CNN
F 3 "" H 5760 3950 50  0001 C CNN
	1    5760 3950
	0    -1   1    0   
$EndComp
$Comp
L D_TVS D?
U 1 1 599333F8
P 6440 3950
F 0 "D?" H 6440 4050 50  0001 C CNN
F 1 "<= 30V" H 6440 3850 50  0000 C CNN
F 2 "" H 6440 3950 50  0001 C CNN
F 3 "" H 6440 3950 50  0001 C CNN
	1    6440 3950
	0    -1   1    0   
$EndComp
$Comp
L Fuse F?
U 1 1 5993370B
P 7120 3340
F 0 "F?" V 7200 3340 50  0001 C CNN
F 1 "200mAF" V 7045 3340 50  0000 C CNN
F 2 "" V 7050 3340 50  0001 C CNN
F 3 "" H 7120 3340 50  0001 C CNN
	1    7120 3340
	0    -1   -1   0   
$EndComp
$Comp
L Fuse F?
U 1 1 59933750
P 7120 4650
F 0 "F?" V 7200 4650 50  0001 C CNN
F 1 "200mAF" V 7045 4650 50  0000 C CNN
F 2 "" V 7050 4650 50  0001 C CNN
F 3 "" H 7120 4650 50  0001 C CNN
	1    7120 4650
	0    -1   -1   0   
$EndComp
$Comp
L GND #PWR?
U 1 1 59933B8B
P 9850 4840
F 0 "#PWR?" H 9850 4590 50  0001 C CNN
F 1 "GND" H 9850 4690 50  0000 C CNN
F 2 "" H 9850 4840 50  0001 C CNN
F 3 "" H 9850 4840 50  0001 C CNN
	1    9850 4840
	1    0    0    -1  
$EndComp
Text Notes 4800 3980 0    59   ~ 0
e.g. 1.5CE36CA
Text Notes 8850 5240 0    59   ~ 0
e.g. 1.5CE27CA
Text Notes 9900 3870 0    60   ~ 0
+15V supply
Text Notes 9900 5760 0    60   ~ 0
-15V supply
Text Notes 3840 2630 0    118  ~ 0
Primary side
Text Notes 6870 2630 0    118  ~ 0
Secondary side
$Comp
L L L?
U 1 1 599562BD
P 6000 3950
F 0 "L?" H 6000 4200 50  0001 C CNN
F 1 "L" H 6000 3700 50  0001 C CNN
F 2 "" H 6000 3950 50  0001 C CNN
F 3 "" H 6000 3950 50  0001 C CNN
	1    6000 3950
	1    0    0    -1  
$EndComp
$Comp
L L L?
U 1 1 5995634A
P 6190 3950
F 0 "L?" H 6190 4200 50  0001 C CNN
F 1 "L" H 6190 3700 50  0001 C CNN
F 2 "" H 6190 3950 50  0001 C CNN
F 3 "" H 6190 3950 50  0001 C CNN
	1    6190 3950
	-1   0    0    -1  
$EndComp
Text Notes 6740 3980 0    59   ~ 0
e.g. 1.5CE36CA
Wire Notes Line
	6100 2810 6100 5040
Wire Wire Line
	6970 3340 6190 3340
Wire Wire Line
	6190 3340 6190 3800
Wire Wire Line
	6970 4650 6190 4650
Wire Wire Line
	6190 4650 6190 4100
Wire Wire Line
	6440 4100 6440 4650
Connection ~ 6440 4650
Wire Wire Line
	6440 3800 6440 3340
Connection ~ 6440 3340
$EndSCHEMATC
