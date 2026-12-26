https://hdlbits.01xz.net/wiki/Exams/m2014_q6b

*Note*: my answer does not use the 3 flip-flops that the question requires. In my opinion that requirement is not realistic. Write maintainable code and let the synthesis tools find the best possible solution for you.

The question asks for 3 flip-flops. The synthesis tool needs 1 LUT.

After synthesis for iCE40:\
![](diagram-ice40.svg)

# Requirements

iCE40HX8K-EVB board.

# Device utilisation

```
 ICESTORM_LC:     2/ 7680     0%
ICESTORM_RAM:     0/   32     0%
       SB_IO:     5/  256     1%
       SB_GB:     0/    8     0%
ICESTORM_PLL:     0/    2     0%
 SB_WARMBOOT:     0/    1     0%
```