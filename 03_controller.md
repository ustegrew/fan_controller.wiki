The controller box houses the microcontroller board, some interface electronics and the user interface elements for configuration and daily operations. 

# Specifications

## Features

  * System
    * Self-contained, i.e. no connection to the internet.
    * Accomodates two temperature/humidity sensors (DHT22 or equivalent).
	* Sensor inputs protected against short circuits and overvoltage.
    * Mains connection via mains socket
    * Backup: Rechargeable battery (Lead acid, sealed, maintenance free)
  * Activity
    * Sensor readout every five minutes.
    * User interface update with every sensor readout.
    * Corrective action once per hour.
    * User interface shows all relevant parameters in one view.
    * In case of sensor failure: Automatic fallback to full manual operation.
	* On mains failure: Automatic fallback to battery operation.
	* On mains reinstatement: Automatic switchover to mains operation.


# User interface

 ![front-panel](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/03/01/controller_box_front-panel_ui_annotations.png)
 
## System details
 
  1.  Detail display. Shows detailed information on items selected via the two scroll buttons (2 and 3).
  2.  Item selection (up). Scrolls the detail display up by one data item.
  3.  Item selection (down). Scrolls the detail display down by one data item.
  4.  Detail group indicator, air quality. Lit when the display shows details about the air quality. 
  5.  Detail group indicator, set parameters. Lit when the display shows system set parameters (e.g. The set room temperature).
  6.  Detail group indicator, other details. Lit when the display shows otehr details (e.g. on failure, what caused the failure).


## Status lights

  8.  Fan runs.
  9.  State: Inside temperature has reached the upper threshold where it's not worth heating further.
  10. State: Inside humidity is high, fan should run if outside air is better.
  11. State: Outside humidity is high, no point retrieving air from outside.
  12. Nothing can be done to improve air quality inside. Lit when states 8, 9, 10 are fulfilled.
  13. System in maintenance mode. All automatic operations are suspended until the fault has been fixed. Details via lights below and via details display.
  14. Inside sensor broken. Details via details display.
  15. Outside sensor broken. Details via details display.


## Controls

  4.  Manual override: Run fan manually for the time set by the FAN_RUN_TIME jumper (on system board, inside the box). Will either run
      15 minutes (Jumper open) or 30 minutes (Jumper closed).
  16. Increase set temperature. Only works when the system is in maintenance mode due to broken sensor.
  17. Decrease set temperature. Only works when the system is in maintenance mode due to broken sensor.
