// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  
  // Inputs
  reg D;
  reg CLK;
  reg RST;
  
  // Outputs
  wire Q;
  wire Q_N;
  
  // Instantiate the D Flip-Flop module
  // Assuming the module is named 'dff' with ports (D, CLK, RST, Q, Q_N)
  dff uut (
    .D(D),
    .CLK(CLK),
    .RST(RST),
    .Q(Q),
    .Q_N(Q_N)
  );
  
  // Clock generation - 10ns period (100MHz)
  initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;  // Toggle clock every 5ns
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    D = 0;
    RST = 1;
    
    // Reset the flip-flop
    #10;
    RST = 0;
    
    // Test different input combinations
    #15;
    D = 1;
    #10;
    
    D = 0;
    #10;
    
    D = 1;
    #10;
    
    D = 0;
    #10;
    
    // Test with reset
    RST = 1;
    #10;
    
    RST = 0;
    #10;
    
    D = 1;
    #10;
    
    // Finish simulation
    $finish;
  end
  
  // Monitor output values
  initial begin
    $monitor("Time: %0t ns, D: %b, CLK: %b, RST: %b, Q: %b, Q_N: %b", 
             $time, D, CLK, RST, Q, Q_N);
  end

endmodule