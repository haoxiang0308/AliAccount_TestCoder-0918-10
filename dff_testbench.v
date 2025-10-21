// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;
    
    // Instantiate the D Flip-Flop module
    d_flip_flop uut (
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
    
    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Reset the flip-flop
        #10;
        reset = 0;
        
        // Test different input combinations
        #10 d = 1;
        #20 d = 0;
        #20 d = 1;
        #20 d = 0;
        
        // Test reset functionality
        #10 reset = 1;
        #10 reset = 0;
        #10 d = 1;
        #20 d = 0;
        
        // End simulation
        #20 $finish;
    end
    
    // Monitor signals
    initial begin
        $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
                 $time, clk, reset, d, q, q_bar);
    end
    
    // Dump file for waveform viewing
    initial begin
        $dumpfile("dff_testbench.vcd");
        $dumpvars(0, dff_testbench);
    end
endmodule

// D Flip-Flop Module (for reference/testing)
module d_flip_flop(
    input clk,
    input reset,
    input d,
    output reg q,
    output wire q_bar
);

    assign q_bar = ~q;

    always @(posedge clk or posedge reset) begin
        if (reset)
            q <= 0;
        else
            q <= d;
    end

endmodule