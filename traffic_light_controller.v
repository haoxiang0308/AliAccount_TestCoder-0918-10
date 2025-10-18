// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light   // East-West lights: [2]Red, [1]Yellow, [0]Green
);

    // Define states
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,
              NS_YELLOW = 3'b010,
              EW_GREEN = 3'b011,
              EW_YELLOW = 3'b100;

    reg [2:0] current_state, next_state;
    
    // Counter for timing
    reg [21:0] counter;  // 22-bit counter for timing control
    parameter NS_GREEN_TIME = 22'd50000000,  // Time for North-South green (50 seconds at 1MHz)
              NS_YELLOW_TIME = 22'd10000000, // Time for North-South yellow (10 seconds at 1MHz)
              EW_GREEN_TIME = 22'd50000000,  // Time for East-West green (50 seconds at 1MHz)
              EW_YELLOW_TIME = 22'd10000000; // Time for East-West yellow (10 seconds at 1MHz)

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Counter for timing control
    always @(posedge clk or posedge reset) begin
        if (reset)
            counter <= 22'b0;
        else if (current_state == next_state)  // Stay in current state
            counter <= counter + 1'b1;
        else
            counter <= 22'b0;  // Reset counter when changing state
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = NS_GREEN;
            NS_GREEN: 
                if (counter >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            NS_YELLOW:
                if (counter >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            EW_GREEN:
                if (counter >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            EW_YELLOW:
                if (counter >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            default: next_state = IDLE;
        endcase
    end

    // Output logic - light control
    always @(*) begin
        case (current_state)
            IDLE: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b100;  // EW: Red
            end
            NS_GREEN: begin
                ns_light = 3'b001;  // NS: Green
                ew_light = 3'b100;  // EW: Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // NS: Yellow
                ew_light = 3'b100;  // EW: Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b001;  // EW: Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b010;  // EW: Yellow
            end
            default: begin
                ns_light = 3'b100;  // NS: Red
                ew_light = 3'b100;  // EW: Red
            end
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period (100MHz for simulation)
    end
    
    // Test sequence
    initial begin
        $display("Time,NS_Light,EW_Light,State Description");
        $monitor("%0t,NS:%b,EW:%b", $time, ns_light, ew_light);
        
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for several cycles
        #600000000;  // Run for about 600 million time units
        
        $finish;
    end

endmodule