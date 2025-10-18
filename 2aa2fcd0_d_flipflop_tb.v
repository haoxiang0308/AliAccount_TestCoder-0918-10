// Testbench for D Flip-Flop
module d_flipflop_tb;
    reg clk;
    reg reset;
    reg D;
    wire Q;

    // Instantiate the D Flip-Flop module
    // Assuming the module is named 'd_flipflop' with inputs clk, reset, D and output Q
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .D(D),
        .Q(Q)
    );

    // Clock generation: 10 time units period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle clk every 5 time units
    end

    // Test stimulus
    initial begin
        // Initialize signals
        reset = 1;
        D = 0;

        // Apply reset
        #10;
        reset = 0;

        // Test data input changes
        #10;
        D = 1;
        #10;
        D = 0;
        #10;
        D = 1;
        #10;
        D = 0;

        // End simulation
        #10;
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time = %0t, clk = %b, reset = %b, D = %b, Q = %b", $time, clk, reset, D, Q);
    end
endmodule