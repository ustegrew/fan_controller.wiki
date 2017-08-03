The controller and the peripherals communicate using a design which minimizes risks from lightning strikes or mechanical damage. We also use the communication lines to power the peripherals. Here are some of the risks we have to minimize:

* **Lightning strikes**. Whilst we can't protect the system from a direct strike we can provide near strike protection. If unchallenged near strikes can lead to electrical surges that destroy circuitry. 
* **Mechanical damage** to the cabling or the outside sensor. This can include water damage.


# Overview

Communication happens by sending signal tones (fixed frequency sine signals) between the controller and the peripherals. These tones are just AC signals which makes it easier to incorporate surge protection into the lines.

[img01]


All communication is digital. We encode the binary signals by presence or absence of a sine tone. "Tone present" means TRUE (1) and "tone absent" means FALSE (0).

[img02]


There are several digital streams, some carrying data, others carrying control signals. Each of these streams has got an associated signal tone frequency (channel). 

[img03]






