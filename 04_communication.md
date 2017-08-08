The controller and the peripherals communicate using a design which minimizes risks from lightning strikes or mechanical damage. We also use the communication lines to power the peripherals. 

![img01](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/04/01/01.png)


Communication happens by sending signal tones (fixed frequency sine signals) between the controller and the peripherals. These tones are just AC signals which makes it easier to incorporate surge protection into the lines.

![img02](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/04/02/02.png)


All communication is digital. We encode the binary signals by presence or absence of a sine tone. "Tone present" means TRUE (1) and "tone absent" means FALSE (0).

![img03](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/04/03/03.png)


There are several digital streams, some carrying data, others carrying control signals. For each data stream we use a unique signal tone frequency (channel). Channel designations:

| Channel# | Carrier [kHz] | Stream  | Meaning                         |
| -------- | ------------- | ------- | ------------------------------- |
| 1        | 15            | WR\_EN  | WRite\_ENable                   |
| 2        | 20            | DATA    | Data stream                     |
| 3        | 25            | CLK     | Clock stream                    |


Regards WR_EN flag:

| Value | Meaning                                                   |
| ----- | --------------------------------------------------------- |
| FALSE | Controller listens to data stream from a periphery device |
| TRUE  | Controller writes data stream to a periphery device       |


![img04](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/misc/noimage.png)


A communication line can carry multiple signal channels. At the receiving end we use a filter bank to separate the channels.

![img05](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/misc/noimage.png)


Using switched tones makes it possible to send signals across transformer separated lines and incorporate surge protection measures. Protection measures are explained [here](https://github.com/ustegrew/fan_controller/wiki/05_surge-protection).


# Switched tone signalling

Switching a carrier on and off produces a wide spectrum with large side bands around the carrier frequency. Each side band contains multiple lobes which makes it look like a comb facing upwards. It turns out that the lobes are spaced apart by the switching frequency. For example, if we switch the carrier on and off a thousand times per second we will see a lobe every kHz. 

![img07](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/misc/noimage.png)


With respect to the bandpass filter at the receiving end - if it is too narrow we might filter between two lobes and thus miss the switched carrier.

![img08](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/misc/noimage.png)


The filter needs to capture the lobe at the center (the carrier frequency) plus a few lobes to the left and the right of the carrier. At each receiving end we need a bandpass filter which has a particular "table top" characteristics, i.e. with a flat top and steep sides. For each channel we'll be using a bandpass with a passband of 4 kHz, i.e. 2 kHz to the right and left of the carrier.

![img09](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/misc/noimage.png)


 This should cater for a maximum switching frequency of 1.5 kHz. However, to make communication reliable we set the switching frequency to two and a half times less than the width of side band, i.e. 2kHz / 2.5 which is 800Hz. Since we transmit very little data from/to sensors and heating valve we don't need high speed data transfer; 800 Baud should be more than enough for this application.







