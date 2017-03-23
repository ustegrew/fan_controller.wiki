The house I live in has got a well used laundry with an attached drying room. The drying room has got wires strapped across where people can hang their washed items and leave them to dry. This means, water from the clothes evaporates into the air which brings a lot of humidity. If the conditions are right the water in the air will condense, most notably on the walls. This encourages mould to grow. I wouldn't hang my clothes into a mouldy cellar!

![Current room](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/01/01/room_current.png)

As with any problem, there are two ways to deal with the mould. The first way is to attack whenever it's there. This means regular cleaning, spraying with chemicals and so on. For obvious reasons, this is a bad way. The other way is to prevent mould from growing in the first place. We don't do bad ways! Therefore this project is about the second the better way: Ensuring that the air is out before the problems are in! We want to ensure the air in the room is always dry enough so that water stays in the air and won't become a home for the mould. The simplest way to get there is to put in a ventilator which expels the moist air so that dryer air from outside replaces it. 

The management already provided a manually controlled fan and a hygrometer in the laundry. In theory, whoever hangs laundry can switch the fan on if the humidity is high. The person must then remember to switch the fan off after an hour or so, otherwise the unit keeps running which wastes electricity and makes noise. The room has heating as well which should be turned off when the fan runs, and back on when the fan is off. Various other complications around the existing system mean that the theory remains just that - people either don't switch the fan on or keep forgetting to switch it off or run it with the heating wide open (blowing money out the window). 

This is where automation comes very handy. Machines do tedious tasks well, so let them kill that mould before it comes! This project provides an automatic solution which

  * Monitors humidity conditions,
  * Switches the fan on when it it comes close to condensation conditions,
  * Operates the heating correctly to keep the money in the house.


# System overview

The ventilator system comprises a controller to coordinate all the activities, a ventilator, a remote controllable heating radiator valve and several sensors. All these will form an integrated system.

![Diagram](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/01/02/block-diagram_expanded.png)

We want a system that is as simple to use as possible ("switch on and forget" principle). In practice, this means:

  * **Few features**. The system is there to keep the room dry by switching a fan on and off. Some extra features actually *do* add value (e.g. switch fan on for a period). But anything else is a distraction.
  * **Few configuration options**. At most a few jumpers inside the controller box.
  * **Few elements for user interaction**. All of the functions must be easy to access.
  * **Self contained**:
    * No network connectivity (e.g. IoT) as this creates a regular-maintenance nightmare (security issues, regular firmware upgrades etc.) and has many other side effects (need for a secure network, encryption, ...). We might as well go back to the old, manually operated fan!
	* No batteries as they will need to be changed which is Yet Another Maintenance Task.
  


## Controller

The controller measures the values from the sensors, operates the radiator valve and switches the fan on and off. For all those activities we use a microcontroller board, the [Arduino Nano](https://www.arduino.cc/en/Main/ArduinoBoardNano). This is a very compact board (18 x 45 mm) and has got all the connections we need: 

  * 22 pins for digital I/O
  * USB port for interaction with another computer (e.g. for programming).
  
The controller box will house access to the configuration options and a few buttons and displays for the day to day user interaction.


## Ventilator

For various reasons the old fan will need to be replaced with a new one. One of the major factors in choosing the right fan is the volume of air we are dealing with.

![Room](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/01/03/environment_room.png)

The laundry room has a floor area of 19 m<sup>2</sup>, and a volume of about 49 m<sup>3</sup>. We want to run the fan for a continouus period of fifteen minutes at a time. To achieve efficient air flow we need a fan with an hourly throughput of airflow of at least four times the room's volume which means at least 200 m<sup>3</sup>. To be sure we add a headroom of ten percent. Therefore we need a ventilator that can push at least 220 m<sup>3</sup> of air per hour. Ventilators like that are available on the market. 

With respect to the air flow direction, we don't want the room's humid air to enter into other areas in the building. Therefore the ventilator will pull the air out of the room, not push it into the room. Below the ventilator will be an air inlet which brings fresh air from outside via a long pipe to the opposite side of the room. Thus there should be a constant air flow through the entire room as long as the ventilator is running. 

The room has a door, leading to a room with low humidity. Since that door is at the opposite side as well there's a good chance the system will work, whether the door is closed or open.

![Air flow](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/01/04/room_planned.png)

The ventilator will be switched via a relay circuit which is connected to one of the digital I/O pins of the microcontroller.


## Sensors

The most important parameters we need to monitor are humidity and temperature. For each measurement we need to capture both these values inside and outside the room. This will give us two pairs of temperature/humidity values per measurement. By comparing both data pairs we can determine whether the ventilator needs to be switched on. 

There is a sensor on the market that delivers both measurements (humidity and temperature) and works wth the Arduino Nano - the [DHT22](http://www.electroschematics.com/11291/arduino-dht22-am2302-tutorial-library). Another possible candidate is the Honeywell [HIH61XX](https://sensing.honeywell.com/honeywell-sensing-humidicon-hih6100-series-product-sheet-009059-6-en.pdf) series which may be more accurate. Someone did some [experiments](http://playground.arduino.cc/Main/HoneywellHumidIconTMDigitalHumidity-TemperatureSensors) trying to make that sensor work with the Arduino.


## Radiator valve

Since the radiator has to be switched on and off we need a remote controllable radiator ventile. A good candidate is the Honeywell [HR20](http://www.homexpertbyhoneywell.com/en-DE/Products/rondostat/Pages/HR-20.aspx). This is a battery driven radiator control unit with an inbuilt microcontroller. Inside the housing is a pinheader which exports power supply pins and a fully bi-directional serial interface. It should be possible to connect the unit to the Arduino controller with a multicore cable and to remotely shut and open the valve. Since it's possible to power the unit from the controller module there's no need to change batteries.

The unit has a temperature configuration (via turn ring at the front). This gives us a nice side effect that when we switch the radiator back on we'll get the room temperature back to whatever it was set before.

This valve has garnered some attention from the engineering community, see [here](https://www.mikrocontroller.net/articles/Heizungssteuerung_mit_Honeywell_HR20) and [here](http://wiki.carluccio.de/images/e/e1/Hr20-analyse.pdf).

