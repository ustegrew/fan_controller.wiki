The controller and the peripherals communicate using a design which minimizes risks from lightning strikes or mechanical damage. We also use the communication lines to power the peripherals. Here are some of the risks we have to minimize:

* **Lightning strikes**. Whilst we can't protect the system from a direct strike we can provide near strike protection. If unchallenged near strikes can lead to electrical surges that destroy circuitry. 
* **Mechanical damage** to the cabling or the outside sensor. This can include water damage.

[img01]


# Overview

Communication happens by sending signal tones (fixed frequency sine signals) between the controller and the peripherals. These tones are just AC signals which makes it easier to incorporate surge protection into the lines.

[img02]


All communication is digital. We encode the binary signals by presence or absence of a sine tone. "Tone present" means TRUE (1) and "tone absent" means FALSE (0).

[img03]


There are several digital streams, some carrying data, others carrying control signals. For each data stream we use a unique signal tone frequency (channel).

[img04]


A communication line can carry multiple signal channels. Logic levels are transmitted by switching the resp. tones on and off.

[img05]


## Surge protection

The greatest risk to the system comes from (near) lightning strikes. These are discharges through (sometimes) hundreds of meters of air due to high potential differences. They can transport high amounts of energy and cause extensive damage in affected electronics. Near strikes aren't just a theoretical threat - I witnessed several events and one such strike took out an entire PBX system.

Lightning strikes damage equipment mainly due to two reasons:

  * **Currents**. When a strike hits electrical currents occur and can find a path across nearby electronics.
  * **EMF**. A lightning strike will emit electromagnetic energy with frequencies up to 30MHz.

[img06]


Surge protection systems need to employ high frequency design and capability for large current spikes to protect circuits adequately. With all protection measures, however, it's unlikely that we can protect against direct strikes or even very near strikes of a few meters away. Anyway, if a direct strike happens we'd be having bigger problems than a broken ventilator!





