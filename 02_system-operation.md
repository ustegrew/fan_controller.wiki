We run the ventilator system 24 hours, every day. There are two modes in which the system operates, *unsupervised mode* and *override mode*.

# Unsupervised mode

Normally, the system runs in "Unsupervised mode". In this mode, the system controller regularly measures all the parameters and initiates the appropriate actions.
At the start of every hour, the controller executes this sequence:

![Airing procedure](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/02/01/airing-procedure.png)


## When fanning is not worth the while

There is one case where it's not worth switching the fan on. That is when the outside air isn't any better than the inside air. The best way to deal with that is to turn the radiator up, so that the air can take more humidity without condensing. A light on the controller box will indicate this condition.


# Overrides

It's always possible that someone would like to have the fan running, regardless. In that case we provide an 'Override' button. On pressing the button, the controller transitions into "Override mode" and executes the following sequence:

![Override procedure](https://raw.githubusercontent.com/ustegrew/fan_controller/master/doc/01_drawings/02/02/override-procedure.png)






