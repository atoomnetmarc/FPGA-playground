https://hdlbits.01xz.net/wiki/Exams/2013_q2bfsm

**Note to self**: *`When x has produced the values 1, 0, 1 in three successive clock cycles`*
This means that `x` can get all kinds of patterns thrown at it before the correct `101` sequence appears.
When I finally understood the question, I added extra states (marked with red arrows) to my state machine to pass the simulation. Those states were missing in my first tries.

Moore Finite State Machine:\
![](statemachine.svg)

Diagram:\
![](diagram.svg)

# Requirements

iCE40HX8K-EVB board.

# Device utilisation

```
 ICESTORM_LC:    20/ 7680     0%
ICESTORM_RAM:     0/   32     0%
       SB_IO:     6/  256     2%
       SB_GB:     1/    8    12%
ICESTORM_PLL:     0/    2     0%
 SB_WARMBOOT:     0/    1     0%
```