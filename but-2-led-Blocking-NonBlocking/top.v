/*

Copyright 2022 Marc Ketel
SPDX-License-Identifier: Apache-2.0

*/

`default_nettype none

module top (
    input  wire CLK,   //100Mhz clock
    input  wire BUT1,
    output wire LED1,
    output wire LED2
);

  blocking blk1 (
      CLK,
      BUT1,
      LED1
  );
  nonblocking nblk1 (
      CLK,
      BUT1,
      LED2
  );

endmodule

module blocking (
    input  wire CLK,
    input  wire BUT,
    output wire LED
);

  reg b1, b2, b3;

  /*
  Blocking assignments execute one after the other. In this example, b3 has the same value as BUT after 1 clock cycle. It creates 1 flip-flop.
  */
  always @(posedge CLK) begin
    b1 = BUT;
    b2 = b1;
    b3 = b2;
  end

  assign LED = ~b3;


endmodule


module nonblocking (
    input  wire CLK,
    input  wire BUT,
    output wire LED
);

  reg nb1, nb2, nb3;

  /*
  Non-blocking assignments all execute at the same time. In this example, nb1 gets the value of BUT and nb2 gets the value that nb1 had in the previous clock cycle. It creates 3 flip-flops in series, so nb3 has the value of BUT after 3 clock cycles.
  */
  always @(posedge CLK) begin
    nb1 <= BUT;
    nb2 <= nb1;
    nb3 <= nb2;
  end

  assign LED = ~nb3;

endmodule
