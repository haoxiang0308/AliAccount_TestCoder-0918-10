// D Flip-Flop with asynchronous reset
`timescale 1ns/1ps

module dff(
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_bar
);

  // Complementary output
  assign q_bar = ~q;

  // D Flip-Flop operation
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;  // Reset output to 0
    else
      q <= d;  // Store input value
  end

endmodule