# Introduction

The house I live in has got a well used laundry with an attached drying room. The drying room has got wires strapped across where people can hang their washed items and leave them to dry. This means, water from the clothes evaporates into the air which brings a lot of humidity. If the conditions are right the water in the air will condense, most notably on the walls. This encourages mould to grow. I wouldn't hang my clothes into a mouldy cellar!

As with any problem, there are two ways to deal with the mould. The first way is to attack whenever it's there. This means regular cleaning, spraying with chemicals and so on. For obvious reasons, this is a bad way. The other way is to prevent mould from growing in the first place. We don't do bad ways! Therefore this project is about the second the better way: Ensuring that the air is out before the problems are in! We want to ensure the air in the room is always dry enough so that water stays in the air and won't become a home for the mould. The simplest way to get there is to put in a ventilator which expels the moist air so that dryer air from outside replaces it. 

The management already provided a manually controlled fan and a hygrometer in the laundry. In theory, whoever hangs laundry can switch it on if the humidity is high. The person must then remember to switch the fan off after an hour or so, otherwise the unit keeps running which wastes electricity and makes noise. The room has heating as well which should be turned off when the fan runs, and back on when the fan is off. Various other complications around the existing system mean that the theory remains just that - people either don't switch the fan on or keep forgetting to switch it off or run it with the heating wide open (blowing money out the window). This is where automation comes very handy. Machines do tedious tasks well, so let them kill that mould before it comes! This project provides an automatic solution which

  * Monitors humidity conditions,
  * Switches the fan on when it it comes close to condensation conditions,
  * Operates the heating correctly to keep the money in the house.

![Current room](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/00/room_current.png)


## Air flow

The laundry room has an area of 19 m<sup>2</sup>, and a volume of about 49 m<sup>3</sup>.

![Room](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/01/environment_room.png)

In this project we want to run the fan for a continouus period of fifteen minutes at a time. To achieve efficient air flow we need a fan with an airflow of four times the room's volume per hour. Therefore, the ventilator should provide an air throughput of at least 200 m<sup>3</sup> per hour. To be sure we add a headroom of ten percent. Therefore we need a ventilator that can push at least 220 m<sup>3</sup> of air per hour. For the new setup it is planned to replace the existing ventilator with a newer one, and Ventilators like that are available on the market. 

With respect to the air flow direction, we don't want the room's humid air to enter into other areas in the building. Therefore the ventilator will pull the air out of the room, not push it into the room. Below the ventilator will be an air inlet which brings fresh outside air via a long pipe to the opposite side of the room. Thus there should be a constant air flow through the entire room as long as the ventilator is running. The room has a door, leading to a room with low humidity. Since that door is at the opposite side as well there's a good chance the system will work, whether the door is closed or open.

![Air flow](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/02/room_planned.png)
