// Testbench for D Flip-Flop
`timescale 1ns/1ps

module d_flipflop_tb;

// Inputs
reg clk;
reg reset;
reg d;

// Outputs
wire q;
wire q_bar;

// Instantiate the D Flip-Flop module
d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period
end

// Test sequence
initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    
    // Reset the flip-flop
    #10;
    reset = 0;
    
    // Test different input values
    #15;
    d = 1;  // Set D to 1
    
    #20;
    d = 0;  // Set D to 0
    
    #20;
    d = 1;  // Set D to 1 again
    
    #20;
    d = 0;  // Set D to 0 again
    
    #20;
    reset = 1;  // Reset the flip-flop
    
    #10;
    reset = 0;  // Release reset
    
    #20;
    $display("Test completed");
    $finish;
end

// Monitor signals
initial begin
    $monitor("Time: %0t ns | Reset: %b | D: %b | Q: %b | Q_Bar: %b", 
             $time, reset, d, q, q_bar);
end

endmodule