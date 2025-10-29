// Traffic Light Controller using Finite State Machine
module traffic_light_controller (
    input clk,
    input reset,
    output reg [2:0] NS_light,  // North-South lights: [2] Red, [1] Yellow, [0] Green
    output reg [2:0] EW_light   // East-West lights: [2] Red, [1] Yellow, [0] Green
);

    // Define states
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,
              NS_YELLOW = 3'b010,
              EW_GREEN = 3'b011,
              EW_YELLOW = 3'b100;
              
    reg [2:0] current_state, next_state;
    
    // Counter for timing
    reg [21:0] counter;  // 22-bit counter for timing delays
    parameter NS_GREEN_TIME = 22'd50000000,  // Time for NS green (50 seconds at 1MHz)
              NS_YELLOW_TIME = 22'd10000000, // Time for NS yellow (10 seconds at 1MHz)
              EW_GREEN_TIME = 22'd50000000,  // Time for EW green (50 seconds at 1MHz)
              EW_YELLOW_TIME = 22'd10000000; // Time for EW yellow (10 seconds at 1MHz)
    
    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 22'b0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 22'b0;  // Reset counter when state changes
            end else begin
                counter <= counter + 1;  // Increment counter each cycle
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: 
                if (!reset) next_state = NS_GREEN;
                else next_state = IDLE;
                
            NS_GREEN:
                if (counter >= NS_GREEN_TIME) next_state = NS_YELLOW;
                else next_state = NS_GREEN;
                
            NS_YELLOW:
                if (counter >= NS_YELLOW_TIME) next_state = EW_GREEN;
                else next_state = NS_YELLOW;
                
            EW_GREEN:
                if (counter >= EW_GREEN_TIME) next_state = EW_YELLOW;
                else next_state = EW_GREEN;
                
            EW_YELLOW:
                if (counter >= EW_YELLOW_TIME) next_state = NS_GREEN;
                else next_state = EW_YELLOW;
                
            default: next_state = IDLE;
        endcase
    end
    
    // Output logic
    always @(*) begin
        case (current_state)
            IDLE: begin
                NS_light = 3'b100;  // Red
                EW_light = 3'b100;  // Red
            end
            NS_GREEN: begin
                NS_light = 3'b001;  // Green
                EW_light = 3'b100;  // Red
            end
            NS_YELLOW: begin
                NS_light = 3'b010;  // Yellow
                EW_light = 3'b100;  // Red
            end
            EW_GREEN: begin
                NS_light = 3'b100;  // Red
                EW_light = 3'b001;  // Green
            end
            EW_YELLOW: begin
                NS_light = 3'b100;  // Red
                EW_light = 3'b010;  // Yellow
            end
            default: begin
                NS_light = 3'b100;  // Red
                EW_light = 3'b100;  // Red
            end
        endcase
    end
    
endmodule

// Testbench for traffic light controller
module tb_traffic_light_controller;
    reg clk;
    reg reset;
    wire [2:0] NS_light;
    wire [2:0] EW_light;
    
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units per cycle (100MHz for simulation)
    end
    
    // Test sequence
    initial begin
        reset = 1;
        #100;
        reset = 0;
        
        // Run simulation for several cycles to observe state transitions
        #500000000;  // Run for a long time to see multiple cycles
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Reset: %b | NS_light: %b (%s) | EW_light: %b (%s)", 
                 $time, reset, 
                 NS_light, 
                 NS_light == 3'b100 ? "RED" : 
                 NS_light == 3'b010 ? "YELLOW" : 
                 NS_light == 3'b001 ? "GREEN" : "UNKNOWN",
                 EW_light,
                 EW_light == 3'b100 ? "RED" : 
                 EW_light == 3'b010 ? "YELLOW" : 
                 EW_light == 3'b001 ? "GREEN" : "UNKNOWN");
    end
    
endmodule