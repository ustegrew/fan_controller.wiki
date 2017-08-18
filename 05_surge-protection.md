There are risks to the ventilator system which will cause damage if not addressed. The most likely ones:

* **Lightning strikes**. Whilst we can't protect the system from a direct strike we can provide near strike protection. If unchallenged near strikes can lead to electrical surges that destroy circuitry. 
* **Mechanical damage** to the cabling or the outside sensor.

Just to mention - we won't address other risks, i.e. earth quakes, sabotage etc. Common sense dictates that it would be overkill to cater for those. If an earthquake hits we surely have bigger problems than a broken ventilator!


## Surge protection

The greatest risk to the system comes from (near) lightning strikes. These are discharges through (sometimes) hundreds of meters of air due to high potential differences. They can transport high amounts of energy and cause extensive damage in affected electronics. Near strikes aren't just a theoretical threat - I witnessed several events and one such strike took out an entire PBX system.

Lightning strikes damage equipment mainly due to two reasons:

  * **Currents**. When a strike hits electrical currents occur and can find a path across nearby electronics.
  * **EMF**<sup>[1](#fn1)</sup>. A lightning strike will emit electromagnetic energy with frequencies up to 30MHz.

![img01](img/05/01/01.png)


There are three potential ways that lightning surges can reach our system and do damage:

  * **Through the comms lines**.
  * **Through the mains connection**.
  * **Direct EMF influence** on one or more modules.


### Comms lines

 On two wire lines there are mainly two types of lightning strike impact:

  * **Differential** strikes. These are strikes where one wire experiences a higher impact than the other, leading to a voltage difference between both wires. This is the more dangerous form of surge.
  * **Common mode** strikes. These are strikes where both wires experience (nearly) the same impact, i.e. there's a relatively small voltage difference between the wires.

As we are using twisted pair wiring our setup is likely to encounter common mode surges.

![img02](img/05/02/02.png)


Our surge protection systems need to employ high frequency design and capability for large current spikes to protect circuits adequately from near strikes. It's unlikely that we can protect against direct strikes or even very near strikes of a few meters away.

We employ several mechanisms to protect against electrical surges. Together these parts form a multilayered defense against surges. They don't all engage at the same time, though; some devices react faster than others:

  * **TVS diodes**. A TVS diode is a fast reacting device which clamps the voltage across its terminals so the voltage doesn't exceed a given maximum level. We use TVS diodes on the circuit side and on the communication link side.
  * **Discharge tube arrestor**. This is a tube with spark gap(s) and filled with an inert gas. As long as the voltage across the spark gap is lower than a given trigger voltage the gas has a very high resistance. Once the voltage rises above the trigger level the gas ionizes and becomes a very good conductor. Gas discharge tubes can take huge surge currents. They aren't fast enough though; that's why we use them in combination with the TVS diodes.
  * **Fuse**. These are quick blow fuses which cut the communication line off when a surge happens. Whilst being called "Quick blow" they are actually the slowest devices. 
  * **Transformer separation**. A passive defense. A transformer separates the electronics from the communication line galvanically and reduces<sup>[2](#fn2)</sup> common mode surges.
  * **Twisted pair wiring**. Another passive defense. Reduces the risk of differential surges.

![img03](img/05/03/03.png)


### Mains connection

All modules are powered by the controller, and the controller is powered from a mains connection. Power surges via mains are likely, not just from lightning strikes, but also from other sources (e.g. vacuum cleaners, power tools, neon lights, mains voltage fluctuation, ...). Since we use a conventional power supply the mains transformer will bear the brunt of these surges. However, part of the destructive energy will reach the electronics on the secondary side of the transformer. That's why we need protection on the primary side and on the secondary side.

On the primary (mains) side we use the standard scheme of a fuse and a varistor (MOV<sup>[3](#fn3)</sup>). On the secondary (controller) side we'll use a network of TVS diodes and fuses to protect against differential and common mode strikes.

![img04](img/05/04/04.png)


A varistor has a huge drawback - it will suffer some damage with every surge. In practice this means we need to change it every time the fuse blows or a near strike has been observed. For now we have to accept the degradation because at this time there is no other device than the metal oxide varistor when it comes to protecting mains lines. To make this varistor change easier we will provide the varistor inside a pluggable module and provide plenty of replacement modules. This makes immediate repair much easier. The modules will be repairable as well. This should make the varistor loss much less painful.


### Power transfer to peripherals

Periphery modules are powered using AC power (50 kHz). We use transformer coupling to achieve galvanic separation. For each connection we'll protect both sides. Controller side will be protected against differential strikes, periphery side will be protected from common mode and differential strikes.

![img04](img/05/05/05.png)


### Direct EMF

As said above, lightning strikes emit electromagnetic radiation. This will lead to induced currents in anything that conducts electricity. We already provide surge protection on the cabled connections. With respect to the modules themselves there are no electronic means to protect them from the EMF influence, because the printed circuit boards themselves become the "antenna" for the EMF. The only way to protect the modules is by shielding them, i.e. encasing each module in its own metal box. Whilst we can't encase all modules completey (e.g. cable inlets, breakouts for LEDs), shielding will go a long way towards protecting the electronics.


## Mechanical damage

Mainly due to animals gnawing on the cables, kids playing and their football scoring a goal on the outside sensor etc. Electrically, this can interrupt the comms line or create a short circuit on it (which is worse). We mitigate this by

  * **Fuses** in the communication line. These are already provided with the surge protection.
  * **Active overcurrent protection** in the power amplifier on the controller side.
  * **High output impedance** circuits in the periphery modules.
  
## In summa...

Adequate protection of the system is a balancing act, but once we get this right it should help with a system that runs for a long time. We don't want to build-to-fail.

<hr style="max-width: 100px; margin: 0px; margin-top: 20px; margin-bottom: 5px;"/>
<ol>
    <li><a name="fn1"/><b>E</b>lectro<b>m</b>agnetic <b>F</b>ield<br/></li>
    <li><a name="fn2"/>A transformer still has capacitive coupling from one side to the other. That's why it can only reduce common mode surges, not eliminate them.</li>
    <li><a name="fn3"/>: <b>M</b>etal <b>O</b>xidec <b>V</b>aristor</li>
</ol>



