// Traffic Light Controller using Finite State Machine
module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] traffic_light  // [2] Red, [1] Yellow, [0] Green
);

    // Define states for the traffic light
    parameter RED    = 3'b001;
    parameter YELLOW = 3'b010;
    parameter GREEN  = 3'b100;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling state duration
    reg [19:0] timer;  // 20-bit timer for longer delays
    parameter RED_TIME    = 20'd5000000;  // Time for red light (adjust as needed)
    parameter YELLOW_TIME = 20'd1000000;  // Time for yellow light (adjust as needed)
    parameter GREEN_TIME  = 20'd3000000;  // Time for green light (adjust as needed)
    
    // State register - updates state on clock edge
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED;
            timer <= 20'd0;
        end
        else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                timer <= 20'd0;  // Reset timer when changing states
            end
            else if (timer < RED_TIME) begin  // Use largest time as max
                timer <= timer + 1;
            end
        end
    end
    
    // Next state logic - determines next state based on current state and timer
    always @(*) begin
        case (current_state)
            RED: begin
                if (timer >= RED_TIME)
                    next_state = GREEN;
                else
                    next_state = RED;
            end
            
            GREEN: begin
                if (timer >= GREEN_TIME)
                    next_state = YELLOW;
                else
                    next_state = GREEN;
            end
            
            YELLOW: begin
                if (timer >= YELLOW_TIME)
                    next_state = RED;
                else
                    next_state = YELLOW;
            end
            
            default: next_state = RED;  // Default to RED state
        endcase
    end
    
    // Output logic - sets the traffic light outputs based on current state
    always @(*) begin
        case (current_state)
            RED:    traffic_light = 3'b001;  // Red only
            YELLOW: traffic_light = 3'b010;  // Yellow only
            GREEN:  traffic_light = 3'b100;  // Green only
            default: traffic_light = 3'b001;  // Default to red
        endcase
    end

endmodule

// Testbench for the traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    wire [2:0] traffic_light;
    
    // Instantiate the traffic light FSM
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .traffic_light(traffic_light)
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
        
        // Run simulation for a while to see state transitions
        #100000000;
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | State: %b | Red: %b, Yellow: %b, Green: %b", 
                 $time, uut.current_state, traffic_light[2], traffic_light[1], traffic_light[0]);
    end

endmodule