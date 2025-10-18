// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with a 4-state FSM
// States: Green_NS (North-South), Yellow_NS, Green_EW (East-West), Yellow_EW
// The controller manages traffic lights for both north-south and east-west directions

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // Synchronous reset
    output reg [2:0] ns_light, // North-South light (0=Red, 1=Yellow, 2=Green)
    output reg [2:0] ew_light  // East-West light (0=Red, 1=Yellow, 2=Green)
);

    // Define states for the FSM
    typedef enum reg [1:0] {
        GREEN_NS  = 2'b00,  // North-South Green, East-West Red
        YELLOW_NS = 2'b01,  // North-South Yellow, East-West Red
        GREEN_EW  = 2'b10,  // North-South Red, East-West Green
        YELLOW_EW = 2'b11   // North-South Red, East-West Yellow
    } state_t;

    state_t current_state, next_state;

    // Timer for controlling state duration
    reg [23:0] timer;  // 24-bit counter for longer timing
    parameter T_GREEN  = 24'd5000000;  // Green light duration (adjust as needed)
    parameter T_YELLOW = 24'd1000000;  // Yellow light duration (adjust as needed)
    parameter T_RED    = 24'd5000000;  // Red light duration (same as opposite green)

    // State transition logic
    always_ff @(posedge clk) begin
        if (reset) begin
            current_state <= GREEN_NS;
            timer <= 24'd0;
        end else begin
            current_state <= next_state;
            if (current_state == next_state) begin
                timer <= timer + 1'b1;
            end else begin
                timer <= 24'd0;
            end
        end
    end

    // Next state logic
    always_comb begin
        case (current_state)
            GREEN_NS: begin
                if (timer >= T_GREEN)
                    next_state = YELLOW_NS;
                else
                    next_state = GREEN_NS;
            end
            YELLOW_NS: begin
                if (timer >= T_YELLOW)
                    next_state = GREEN_EW;
                else
                    next_state = YELLOW_NS;
            end
            GREEN_EW: begin
                if (timer >= T_GREEN)
                    next_state = YELLOW_EW;
                else
                    next_state = GREEN_EW;
            end
            YELLOW_EW: begin
                if (timer >= T_YELLOW)
                    next_state = GREEN_NS;
                else
                    next_state = YELLOW_EW;
            end
            default: next_state = GREEN_NS;
        endcase
    end

    // Output logic - set light values based on current state
    always_ff @(posedge clk) begin
        if (reset) begin
            ns_light <= 3'd0;  // Red
            ew_light <= 3'd0;  // Red
        end else begin
            case (current_state)
                GREEN_NS: begin
                    ns_light <= 3'd2;  // Green
                    ew_light <= 3'd0;  // Red
                end
                YELLOW_NS: begin
                    ns_light <= 3'd1;  // Yellow
                    ew_light <= 3'd0;  // Red
                end
                GREEN_EW: begin
                    ns_light <= 3'd0;  // Red
                    ew_light <= 3'd2;  // Green
                end
                YELLOW_EW: begin
                    ns_light <= 3'd0;  // Red
                    ew_light <= 3'd1;  // Yellow
                end
                default: begin
                    ns_light <= 3'd0;  // Red
                    ew_light <= 3'd0;  // Red
                end
            endcase
        end
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;

    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end

    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for several cycles
        #150000000;  // Run for a long enough time to see state transitions
        
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS Light: %0d | EW Light: %0d | State: %s", 
                 $time, ns_light, ew_light, 
                 uut.current_state == uut.GREEN_NS  ? "GREEN_NS"  :
                 uut.current_state == uut.YELLOW_NS ? "YELLOW_NS" :
                 uut.current_state == uut.GREEN_EW  ? "GREEN_EW"  :
                 uut.current_state == uut.YELLOW_EW ? "YELLOW_EW" : "UNKNOWN");
    end
    
endmodule