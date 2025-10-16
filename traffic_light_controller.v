// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with red, yellow, and green lights
// for both North-South and East-West directions

module traffic_light_controller (
    input clk,          // System clock
    input reset,        // Synchronous reset
    output reg [2:0] ns_light,  // North-South light: [2]=Red, [1]=Yellow, [0]=Green
    output reg [2:0] ew_light   // East-West light: [2]=Red, [1]=Yellow, [0]=Green
);

    // Define states for the traffic light controller
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,    // North-South Green, East-West Red
              NS_YELLOW = 3'b010,   // North-South Yellow, East-West Red
              EW_GREEN = 3'b011,    // North-South Red, East-West Green
              EW_YELLOW = 3'b100;   // North-South Red, East-West Yellow

    reg [2:0] current_state, next_state;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE:        next_state = NS_GREEN;
            NS_GREEN:    next_state = NS_YELLOW;
            NS_YELLOW:   next_state = EW_GREEN;
            EW_GREEN:    next_state = EW_YELLOW;
            EW_YELLOW:   next_state = NS_GREEN;  // Cycle back to NS_GREEN
            default:     next_state = IDLE;
        endcase
    end

    // Output logic
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            ns_light <= 3'b100;  // NS: Red
            ew_light <= 3'b100;  // EW: Red
        end else begin
            case (current_state)
                NS_GREEN: begin
                    ns_light <= 3'b001;  // NS: Green
                    ew_light <= 3'b100;  // EW: Red
                end
                NS_YELLOW: begin
                    ns_light <= 3'b010;  // NS: Yellow
                    ew_light <= 3'b100;  // EW: Red
                end
                EW_GREEN: begin
                    ns_light <= 3'b100;  // NS: Red
                    ew_light <= 3'b001;  // EW: Green
                end
                EW_YELLOW: begin
                    ns_light <= 3'b100;  // NS: Red
                    ew_light <= 3'b010;  // EW: Yellow
                end
                default: begin
                    ns_light <= 3'b100;  // NS: Red
                    ew_light <= 3'b100;  // EW: Red
                end
            endcase
        end
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_controller;
    reg clk, reset;
    wire [2:0] ns_light, ew_light;

    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit period
    end

    // Test sequence
    initial begin
        reset = 1;
        #10;
        reset = 0;
        
        // Run for several cycles to observe state transitions
        #200;
        
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | State: %b | NS Light: R=%b Y=%b G=%b | EW Light: R=%b Y=%b G=%b", 
                 $time, uut.current_state, 
                 ns_light[2], ns_light[1], ns_light[0],
                 ew_light[2], ew_light[1], ew_light[0]);
    end
    
endmodule