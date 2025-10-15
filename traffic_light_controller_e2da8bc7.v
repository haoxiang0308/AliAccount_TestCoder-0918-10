// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 4 states:
// - RED_ONLY: Red light for main road
// - RED_AMBER: Red and amber for main road (transition to green)
// - GREEN_ONLY: Green light for main road
// - AMBER_ONLY: Amber light for main road (transition to red)

module traffic_light_fsm (
    input wire clk,          // System clock
    input wire reset,        // Active high reset
    output reg [2:0] main_light,   // Main road light: [2] Red, [1] Amber, [0] Green
    output reg [2:0] side_light    // Side road light: [2] Red, [1] Amber, [0] Green
);

    // Define states
    parameter RED_ONLY = 3'b000;
    parameter RED_AMBER = 3'b001;
    parameter GREEN_ONLY = 3'b010;
    parameter AMBER_ONLY = 3'b011;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling state duration
    reg [23:0] timer;  // 24-bit timer for longer delays
    parameter RED_TIME = 24'd5000000;      // Time for red light (5 seconds at 1MHz)
    parameter RED_AMBER_TIME = 24'd1000000; // Time for red+amber (1 second at 1MHz)
    parameter GREEN_TIME = 24'd5000000;    // Time for green light (5 seconds at 1MHz)
    parameter AMBER_TIME = 24'd2000000;    // Time for amber light (2 seconds at 1MHz)
    
    // State register - updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_ONLY;
            timer <= 24'd0;
        end
        else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                timer <= 24'd0;  // Reset timer when changing states
            end
            else begin
                timer <= timer + 1'b1;  // Increment timer
            end
        end
    end
    
    // Next state logic - determines next state based on current state and timer
    always @(*) begin
        case (current_state)
            RED_ONLY: begin
                if (timer >= RED_TIME)
                    next_state = RED_AMBER;
                else
                    next_state = RED_ONLY;
            end
            
            RED_AMBER: begin
                if (timer >= RED_AMBER_TIME)
                    next_state = GREEN_ONLY;
                else
                    next_state = RED_AMBER;
            end
            
            GREEN_ONLY: begin
                if (timer >= GREEN_TIME)
                    next_state = AMBER_ONLY;
                else
                    next_state = GREEN_ONLY;
            end
            
            AMBER_ONLY: begin
                if (timer >= AMBER_TIME)
                    next_state = RED_ONLY;
                else
                    next_state = AMBER_ONLY;
            end
            
            default: next_state = RED_ONLY;  // Safe default
        endcase
    end
    
    // Output logic - sets the light outputs based on current state
    always @(*) begin
        case (current_state)
            RED_ONLY: begin
                main_light = 3'b100;   // Red only for main road
                side_light = 3'b001;   // Green for side road
            end
            
            RED_AMBER: begin
                main_light = 3'b110;   // Red and amber for main road
                side_light = 3'b000;   // All off for side road (transition period)
            end
            
            GREEN_ONLY: begin
                main_light = 3'b001;   // Green only for main road
                side_light = 3'b100;   // Red for side road
            end
            
            AMBER_ONLY: begin
                main_light = 3'b010;   // Amber only for main road
                side_light = 3'b100;   // Red for side road
            end
            
            default: begin
                main_light = 3'b100;   // Default to red for safety
                side_light = 3'b001;   // Green for side road
            end
        endcase
    end
    
endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] main_light;
    wire [2:0] side_light;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units = 100ns period = 10MHz
    end
    
    // Test sequence
    initial begin
        $display("Time, Main Light (RAG), Side Light (RAG)");
        $monitor("%0t, %b, %b", $time, main_light, side_light);
        
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for 20 seconds of simulated time
        #200000000;
        $finish;
    end
endmodule