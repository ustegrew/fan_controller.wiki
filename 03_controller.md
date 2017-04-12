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
  1. System detail display. Shows detailed information on groups selected via the two group selection buttons (2 and 3).
  2. System detail, item selection (up). Scrolls the detail display up by one data item.
  3. System detail, item selection (down). Scrolls the detail display down by one data item.
  
