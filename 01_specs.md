# Specifications

The ventilator system comprises a ventilator, a remote controllable heating radiator valve, several sensors and a controller to coordinate all the activities.

![Block diagram](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/00_readme/img/block-diagram.png)


## Ventilator

The laundry room has an area of 19 m<sup>2</sup>, and a volume of about 49 m<sup>3</sup>.

![Room](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/01/environment_room.png)

In this project we want to run the fan for a continouus period of fifteen minutes at a time. To achieve efficient air flow we need a fan with an airflow of four times the room's volume per hour which means at least 200 m<sup>3</sup>. To be sure we add a headroom of ten percent. Therefore we need a ventilator that can push at least 220 m<sup>3</sup> of air per hour. For the new setup it is planned to replace the existing ventilator with a newer one, and Ventilators like that are available on the market. 

With respect to the air flow direction, we don't want the room's humid air to enter into other areas in the building. Therefore the ventilator will pull the air out of the room, not push it into the room. Below the ventilator will be an air inlet which brings fresh outside air via a long pipe to the opposite side of the room. Thus there should be a constant air flow through the entire room as long as the ventilator is running. The room has a door, leading to a room with low humidity. Since that door is at the opposite side as well there's a good chance the system will work, whether the door is closed or open.

![Air flow](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/02/room_planned.png)


## Radiator valve


## Sensors


## Controller

The controller coordinates all activities 
The system is designed for minimal user interaction and should "just work". We will provide a few buttons and displays on the controller's box, but otherwise it will be a self contained system doing it's task in the background. 
