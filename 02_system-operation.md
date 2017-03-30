# Temperature, dew point, and all that

According to Wikidpedia, the dew point is "the temperature to which air must be cooled to become saturated with water vapor. When further cooled, the airborne water vapor will condense to form liquid dew."<sup>[1](#user-content-fn1)</sup> In other words, if the temperature in the room falls below the dew point water will condense on surfaces. Once that happens the fungi will move in!


## Preventing condensation

To prevent condensation (and mould) our system attempts to keep the dew point a few degrees below the room temperature. We execute two methods: 

  1. **Expel inside air and replace it with outside air**. Often, the outside air has a lower dew point than the inside air (especially in a laundry drying room). If we extract the inside air out and allow outside air in we get a lower dewpoint, making condensation less likely.
  2. **Raise the inside temperature**. This will decrease the relative humidity in the room which will lower the dew point.
  
What we do depends on various parameters like the temperature inside, the relative humidity inside and the difference between the dewpoint inside and outside.

<a name="user-content-actions">
<!-- Could use markdown for the table, but that seems to not work sometimes   -->
<!-- Won't use border styles but old school border attribute; so much simper! -->
<table border="1">
    <tr><td>Temperature inside</td><td>Humidity inside</td><td>Dewpoint diff</td><td>New fan state</td><td>New temperature</td><td>Remark</td></tr>
    <tr><td>&lt; 16</td><td>&lt; 45</td><td>&lt;= 3</td><td>OFF</td><td>16</td><td>&nbsp;</td></tr>
    <tr><td>&lt; 16</td><td>&lt; 45</td><td>&gt; 3</td><td>OFF</td><td>16</td><td>&nbsp;</td></tr>
    <tr><td>&lt; 16</td><td>&gt;= 45, &lt;= 70</td><td>&lt;= 3</td><td>OFF</td><td>22</td><td>&nbsp;</td></tr>
    <tr><td>&lt; 16</td><td>&gt;= 45, &lt;= 70</td><td>&gt; 3</td><td>OFF</td><td>22</td><td>&nbsp;</td></tr>
    <tr><td>&lt; 16</td><td>&gt; 70</td><td>&lt;= 3</td><td>OFF</td><td>25</td><td>&nbsp;</td></tr>
    <tr><td>&lt; 16</td><td>&gt; 70</td><td>&gt; 3</td><td><b>ON</b></td><td>25</td><td>&nbsp;</td></tr>
    <tr><td>&gt;= 16, &lt;= 22</td><td>&lt; 45</td><td>&lt;= 3</td><td>OFF</td><td>16</td><td>&nbsp;</td></tr>
    <tr><td>&gt;= 16, &lt;= 22</td><td>&lt; 45</td><td>&gt; 3</td><td>OFF</td><td>16</td><td>&nbsp;</td></tr>
    <tr><td>&gt;= 16, &lt;= 22</td><td>&gt;= 45, &lt;= 70</td><td>&lt;= 3</td><td>OFF</td><td>22</td><td>&nbsp;</td></tr>
    <tr><td>&gt;= 16, &lt;= 22</td><td>&gt;= 45, &lt;= 70</td><td>&gt; 3</td><td>OFF</td><td>22</td><td>&nbsp;</td></tr>
    <tr><td>&gt;= 16, &lt;= 22</td><td>&gt; 70</td><td>&lt;= 3</td><td>OFF</td><td>25</td><td>&nbsp;</td></tr>
    <tr><td>&gt;= 16, &lt;= 22</td><td>&gt; 70</td><td>&gt; 3</td><td><b>ON</b></td><td>25</td><td>&nbsp;</td></tr>
    <tr><td>&gt; 22</td><td>&lt; 45</td><td>&lt;= 3</td><td>OFF</td><td>22</td><td>&nbsp;</td></tr>
    <tr><td>&gt; 22</td><td>&lt; 45</td><td>&gt; 3</td><td>OFF</td><td>22</td><td>&nbsp;</td></tr>
    <tr><td>&gt; 22</td><td>&gt;= 45, &lt;= 70</td><td>&lt;= 3</td><td>OFF</td><td>25</td><td>&nbsp;</td></tr>
    <tr><td>&gt; 22</td><td>&gt;= 45, &lt;= 70</td><td>&gt; 3</td><td>OFF</td><td>25</td><td>&nbsp;</td></tr>
    <tr><td>&gt; 22</td><td>&gt; 70</td><td>&lt;= 3</td><td>OFF</td><td>25</td><td>Alert lamp</td></tr>
    <tr><td>&gt; 22</td><td>&gt; 70</td><td>&gt; 3</td><td><b>ON</b></td><td>25</td><td>&nbsp;</td></tr>
</table>


## System operation

The ventilator system runs 24 hours, every day. Every five minutes the controller takes measurements of the air quality and updates the displays. If it's at the beginning of an hour the controller adjusts the fan state and radiator setting as indicated in the table [above](#user-content-actions). The fan is always running for a set delay time. The delay time can be set with a jumper inside the controller box - to either 15 minutes or 30 minutes.

![Airing procedure](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/02/01/main-loop.png)

When the fan runs, the system switches the heating off (i.e. sets the termostat to a low temperature). When the fan is switched off, the heating is switched back on. Both sequences:

![On/Off sequences](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/02/02/switch-sequence.png)


## Override

It's always possible that someone would like to have the fan running, regardless. In that case the fan can be switched on via an override button on the controller's box. This will run the fan for the set delay time.

![Override procedure](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/02/03/override-procedure.png)

## Maintenance mode

When temperature and humidity are outside of their resp. valid ranges the most likely reason will be a broken sensor. When that happens the system switches to maintenance mode. The controller will stop operating the ventilor and the heating until the problem has been fixed. Heating and ventilation can still be operated manually from buttons on the controller box. Valid ranges for temperature and humidity are -40 degC...80 degC and 0% to 100%, respectively.

<hr/>

<a name="user-content-fn1">[1] [https://en.wikipedia.org/wiki/Dew_point](https://en.wikipedia.org/wiki/Dew_point)</a>
