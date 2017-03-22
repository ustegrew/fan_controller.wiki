# Introduction

The house I live in has got a well used laundry with an attached drying room. The drying room has got wires strapped across where people can hang their washed items and leave them to dry. This means, water from the clothes evaporates into the air which brings a lot of humidity. If the conditions are right the water in the air will condense, most notably on the walls. This encourages mould to grow. I wouldn't hang my clothes into a mouldy cellar!

![Current room](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/00/room_current.png)

As with any problem, there are two ways to deal with the mould. The first way is to attack whenever it's there. This means regular cleaning, spraying with chemicals and so on. For obvious reasons, this is a bad way. The other way is to prevent mould from growing in the first place. We don't do bad ways! Therefore this project is about the second the better way: Ensuring that the air is out before the problems are in! We want to ensure the air in the room is always dry enough so that water stays in the air and won't become a home for the mould. The simplest way to get there is to put in a ventilator which expels the moist air so that dryer air from outside replaces it. 

The management already provided a manually controlled fan and a hygrometer in the laundry. In theory, whoever hangs laundry can switch it on if the humidity is high. The person must then remember to switch the fan off after an hour or so, otherwise the unit keeps running which wastes electricity and makes noise. The room has heating as well which should be turned off when the fan runs, and back on when the fan is off. Various other complications around the existing system mean that the theory remains just that - people either don't switch the fan on or keep forgetting to switch it off or run it with the heating wide open (blowing money out the window). 

This is where automation comes very handy. Machines do tedious tasks well, so let them kill that mould before it comes! This project provides an automatic solution which

  * Monitors humidity conditions,
  * Switches the fan on when it it comes close to condensation conditions,
  * Operates the heating correctly to keep the money in the house.

