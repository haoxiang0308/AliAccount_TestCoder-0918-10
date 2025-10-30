// Traffic Light Controller using Finite State Machine
module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] NS_light, // North-South lights: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] EW_light  // East-West lights: [2]Red, [1]Yellow, [0]Green
);

    // Define states
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,   // North-South Green, East-West Red
              NS_YELLOW = 3'b010,  // North-South Yellow, East-West Red
              EW_GREEN = 3'b011,   // North-South Red, East-West Green
              EW_YELLOW = 3'b100;  // North-South Red, East-West Yellow

    reg [2:0] current_state, next_state;
    
    // Counter for timing control
    reg [23:0] counter; // 24-bit counter for longer timing
    parameter NS_GREEN_TIME = 24'd50000000;  // 50 million cycles ~ 500ms at 100MHz
    parameter YELLOW_TIME = 24'd10000000;    // 10 million cycles ~ 100ms at 100MHz
    parameter EW_GREEN_TIME = 24'd50000000;  // 50 million cycles ~ 500ms at 100MHz
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 24'd0;
        end else begin
            current_state <= next_state;
            if (next_state == current_state) begin
                counter <= counter + 1'b1;
            end else begin
                counter <= 24'd0;
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = NS_GREEN;
            
            NS_GREEN: 
                if (counter >= NS_GREEN_TIME - 1)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
                    
            NS_YELLOW:
                if (counter >= YELLOW_TIME - 1)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
                    
            EW_GREEN:
                if (counter >= EW_GREEN_TIME - 1)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
                    
            EW_YELLOW:
                if (counter >= YELLOW_TIME - 1)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
                    
            default: next_state = IDLE;
        endcase
    end
    
    // Output logic - light control
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                NS_light = 3'b001;  // Green ON
                EW_light = 3'b100;  // Red ON
            end
            NS_YELLOW: begin
                NS_light = 3'b010;  // Yellow ON
                EW_light = 3'b100;  // Red ON
            end
            EW_GREEN: begin
                NS_light = 3'b100;  // Red ON
                EW_light = 3'b001;  // Green ON
            end
            EW_YELLOW: begin
                NS_light = 3'b100;  // Red ON
                EW_light = 3'b010;  // Yellow ON
            end
            default: begin  // IDLE state
                NS_light = 3'b100;  // Red ON
                EW_light = 3'b100;  // Red ON
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk;
    reg reset;
    wire [2:0] NS_light;
    wire [2:0] EW_light;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns period (100MHz)
    end
    
    // Initialize and run simulation
    initial begin
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for several cycles to see the pattern
        #1500000000;  // Run for ~1.5 billion cycles to see multiple state changes
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS_Lights: %b (R=%b Y=%b G=%b) | EW_Lights: %b (R=%b Y=%b G=%b)", 
                 $time, 
                 NS_light, NS_light[2], NS_light[1], NS_light[0],
                 EW_light, EW_light[2], EW_light[1], EW_light[0]);
    end
    
endmodule