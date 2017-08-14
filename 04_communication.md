The controller and the peripherals communicate using a design which minimizes risks from lightning strikes or mechanical damage. We also use the communication lines to power the peripherals. For each peripheral, there is one comms line to the controller.

![img01](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/04/01/01.png)


Communication happens by sending signal tones (fixed frequency sine signals) between the controller and the peripherals. These tones are just AC signals which makes it easier to incorporate surge protection into the lines.

![img02](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/04/02/02.png)


All communication is digital. We encode the binary signals by presence or absence of a sine tone. "Tone present" means TRUE (1) and "tone absent" means FALSE (0).

![img03](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/04/03/03.png)


There are several digital streams, some carrying data, others carrying control signals. For each data stream we use a unique signal tone frequency (channel). We use two channels, identified by their channel number:

| Channel# | Carrier [kHz] | Stream  | Meaning                         |
| -------- | ------------- | ------- | ------------------------------- |
| 1        | 15            | SDA     | Data stream                     |
| 2        | 25            | SCL     | Clock stream                    |


A communication line carries all two channels simultaneously. 

![img04](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/04/04/04.png)


Using switched tones makes it possible to send signals across transformer separated lines and incorporate surge protection measures. 

![img05](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/04/05/05.png)


Protection measures are explained [here](https://github.com/ustegrew/fan_controller/wiki/05_surge-protection).


# Switched tone signalling

Switching a carrier on and off produces a wide spectrum with large side bands around the carrier frequency. Each side band contains multiple lobes which makes it look like a comb facing upwards. It turns out that the lobes are spaced apart by the switching frequency. In the image below we switch a 25kHz carrier on and off 260 times per second. As a result, there's a lobe every 260 Hz.

![img06](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/04/06/06.png)


With respect to the bandpass filter at the receiving end - if it is too narrow we might filter between two lobes and thus miss the switched carrier.

![img07](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/04/07/07.png)


The filter needs to capture the lobe at the center (the carrier frequency) plus a few lobes to the left and the right of the carrier. At each receiving end we need a bandpass filter which has a particular "table top" characteristics, i.e. with a flat top and steep sides.

![img08](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/04/08/08.png)


For each channel we'll be using a bandpass with a passband of 4 kHz, i.e. 2 kHz to the right and left of the carrier. After the bandpass we have a signal with a usable spectrum.

![img09](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/04/09/spectrum.jpg)


Post detector, the filtered signal bursts still yield usable logic levels.

![img10](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/04/10/signal.jpg)


A bandpass with 4kHz passband should cater for a maximum switching frequency of 1.5 kHz. However, to make communication reliable we set the switching frequency to two and a half times less than the width of side band, i.e. 2kHz / 2.5 which is 800Hz. Since we transmit very little data from/to sensors and heating valve we don't need high speed data transfer; 800 Baud should be more than enough for this application. 


# I2C architecture

This system has got one controller and several peripherals. Various communication architectures cater for this scenario. We choose the I2C architecture because it works with a simple setup (a single bus for multiple stakeholders) and is widely used with Arduino libraries available to support it.




