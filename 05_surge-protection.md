There are risks to the ventilator system which will cause damage if not addressed. The most likely ones:

* **Lightning strikes**. Whilst we can't protect the system from a direct strike we can provide near strike protection. If unchallenged near strikes can lead to electrical surges that destroy circuitry. 
* **Mechanical damage** to the cabling or the outside sensor.

Just to mention - we won't address other risks, i.e. earth quakes, sabotage etc. Common sense dictates that it would be overkill to cater for those. If an earthquake hits we surely have bigger problems than a broken ventilator!


## Surge protection

The greatest risk to the system comes from (near) lightning strikes. These are discharges through (sometimes) hundreds of meters of air due to high potential differences. They can transport high amounts of energy and cause extensive damage in affected electronics. Near strikes aren't just a theoretical threat - I witnessed several events and one such strike took out an entire PBX system.

Lightning strikes damage equipment mainly due to two reasons:

  * **Currents**. When a strike hits electrical currents occur and can find a path across nearby electronics.
  * **EMF**. A lightning strike will emit electromagnetic energy with frequencies up to 30MHz.

![img01](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/misc/noimage.png)


 On two wire lines there are mainly two types of lightning strike impact:

  * **Differential** surges. These are surges where one wire experiences a higher impact than the other, leading to a voltage difference between both wires. This is the more dangerous form of surge.
  * **Common mode** strikes. These are strikes where both wires experience (nearly) the same impact, i.e. there's a relatively small voltage difference between the wires.

![img02](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/misc/noimage.png)

Most likely, our setup will encounter near strikes causing common mode surges.

Our surge protection systems need to employ high frequency design and capability for large current spikes to protect circuits adequately from near strikes. It's unlikely that we can protect against direct strikes or even very near strikes of a few meters away.

We employ several mechanisms to protect against electrical surges. Together these parts form a multilayered defense against surges. They don't all engage at the same time, though; some devices react faster than others:

  * **TVS diodes** (outside, inside). A TVS diode is a fast reacting device which clamps the voltage across its terminals so the voltage doesn't exceed a given maximum level. We use TVS diodes on the circuit side and on the communication link side.
  * **Discharge tube arrestor**. This is a tube which contains an inert gas across a spark gap. As long as the voltage across the spark gap is lower than a given trigger voltage the gas has a very high resistance. Once the voltage rises above the trigger level the gas ionizes and becomes a very good conductor. Gas discharge tubes can take huge surge currents. They aren't fast enough though; that's why we use them in combination with the TVS diodes.
  * **Fuse**. These are quick blow fuses which cut the communication line off when a surge happens. Whilst being called "Quick blow" they are actually the slowest devices. 
  * **Transformer separation**. A passive defense. A transformer separates the electronics from the communication line and blocks common mode surges.
  * **Twisted pair wiring**. Another passive defense. Reduces the risk of differential surges.

![img03](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/misc/noimage.png) -> Incoporate 'inside' vs 'outside' in illustration.


## Mechanical damage

Mainly due to animals gnawing on the cables, kids playing and their football scoring a goal on the outside sensor etc. Electrically, this can create a short circuit on the comms line. We mitigate this by

  * **Fuses** in the communication line. These are already provided with the surge protection.
  * **Active overcurrent protection** in the power amplifier on the controller side.
  * **High output impedance** circuits in the periphery modules.
  
![img04](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/misc/noimage.png)


## In summa...

Adequate protection of the system is a balancing act, but once we get this right it should help with a system that runs for a long time. We don't want to build-to-fail.
