The controller and the peripherals communicate using a design which minimizes risks from lightning strikes or mechanical damage. We also use the communication lines to power the peripherals. 

![img01](#url)


# Overview

Communication happens by sending signal tones (fixed frequency sine signals) between the controller and the peripherals. These tones are just AC signals which makes it easier to incorporate surge protection into the lines.

![img02](#url)


All communication is digital. We encode the binary signals by presence or absence of a sine tone. "Tone present" means TRUE (1) and "tone absent" means FALSE (0).

![img03](#url)


There are several digital streams, some carrying data, others carrying control signals. For each data stream we use a unique signal tone frequency (channel). At the receiving end we use a filter bank to separate the channels.

![img04](#url)


A communication line can carry multiple signal channels. Logic levels are transmitted by switching the resp. tones on and off.

![img05](#url)


Using switched tones makes it possible to send signals across transformer separated lines and incorporate surge protection measures.

![img06](#url)


Protection measures are explained [here](#link).


## Switched tone signalling

Switching a carrier on and off produces a wide spectrum with large side bands around the carrier frequency. Each side band contains multiple lobes which makes it look like a comb facing upwards.

![img](#url)


The comb shaped spectrum requires a bandpass filter at the receiving end which has a particular table top characteristics, i.e. steep sides and a flat top.

![img](#url)


If the bandpass filter is too narrow we might filter between two lobes and thus miss the switched carrier.

![img](#url)


It turns out that the lobes are spaced apart by the switching frequency. In my tests I switched a 25 kHz carrier about 260 times per second and got a spectrum with lobes that were 260 Hz apart.


## Bit rate






