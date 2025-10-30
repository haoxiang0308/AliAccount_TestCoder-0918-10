// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  // D Flip-Flop inputs and outputs
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;

  // Instantiate the D Flip-Flop module
  // Note: This assumes a DFF module with inputs clk, reset, d and outputs q, q_bar
  dff uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );

  // Clock generation - 10ns period
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clk every 5 time units to get 10ns period
  end

  // Test sequence
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    $display("At time %0t: Reset = %b, D = %b, Q = %b, Q_bar = %b", $time, reset, d, q, q_bar);
    
    // Release reset and test input changes
    reset = 0;
    #10;
    $display("At time %0t: Reset = %b, D = %b, Q = %b, Q_bar = %b", $time, reset, d, q, q_bar);
    
    // Test different D inputs
    d = 1;
    #10;
    $display("At time %0t: Reset = %b, D = %b, Q = %b, Q_bar = %b", $time, reset, d, q, q_bar);
    
    d = 0;
    #10;
    $display("At time %0t: Reset = %b, D = %b, Q = %b, Q_bar = %b", $time, reset, d, q, q_bar);
    
    d = 1;
    #10;
    $display("At time %0t: Reset = %b, D = %b, Q = %b, Q_bar = %b", $time, reset, d, q, q_bar);
    
    d = 0;
    #10;
    $display("At time %0t: Reset = %b, D = %b, Q = %b, Q_bar = %b", $time, reset, d, q, q_bar);
    
    // Test reset functionality again
    reset = 1;
    #10;
    $display("At time %0t: Reset = %b, D = %b, Q = %b, Q_bar = %b", $time, reset, d, q, q_bar);
    
    // End simulation
    #20;
    $finish;
  end

  // Monitor all signals
  initial begin
    $monitor("Time=%0t | CLK=%b RESET=%b D=%b Q=%b Q_BAR=%b", $time, clk, reset, d, q, q_bar);
  end
  
endmodule