// Traffic Light Controller using Finite State Machine
// This module controls a simple traffic light system with RED, YELLOW, GREEN lights
// States: RED -> GREEN -> YELLOW -> RED (cycle)

module traffic_light_controller (
    input wire clk,          // System clock
    input wire reset,        // Active high reset
    output reg [2:0] lights  // 3-bit output: [2] RED, [1] YELLOW, [0] GREEN
);

    // Define states for the traffic light FSM
    typedef enum logic [1:0] {
        RED_STATE   = 2'b00,  // RED light ON
        GREEN_STATE = 2'b01,  // GREEN light ON
        YELLOW_STATE = 2'b10  // YELLOW light ON
    } state_t;

    state_t current_state, next_state;

    // Timer for controlling duration of each light
    reg [23:0] timer;  // 24-bit timer for longer durations
    parameter RED_TIME = 24'd5000000;     // Time for RED light (adjust as needed)
    parameter GREEN_TIME = 24'd3000000;   // Time for GREEN light (adjust as needed)
    parameter YELLOW_TIME = 24'd1000000; // Time for YELLOW light (adjust as needed)

    // State register
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED_STATE;
            timer <= 24'd0;
        end else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                timer <= 24'd0;  // Reset timer when changing state
            end else begin
                timer <= timer + 24'd1;  // Increment timer
            end
        end
    end

    // Next state logic
    always_comb begin
        case (current_state)
            RED_STATE: begin
                if (timer >= RED_TIME) begin
                    next_state = GREEN_STATE;
                end else begin
                    next_state = RED_STATE;
                end
            end
            
            GREEN_STATE: begin
                if (timer >= GREEN_TIME) begin
                    next_state = YELLOW_STATE;
                end else begin
                    next_state = GREEN_STATE;
                end
            end
            
            YELLOW_STATE: begin
                if (timer >= YELLOW_TIME) begin
                    next_state = RED_STATE;
                end else begin
                    next_state = YELLOW_STATE;
                end
            end
            
            default: next_state = RED_STATE;
        endcase
    end

    // Output logic - set the light outputs based on current state
    always_comb begin
        case (current_state)
            RED_STATE: lights = 3'b100;      // RED ON, others OFF
            GREEN_STATE: lights = 3'b001;    // GREEN ON, others OFF
            YELLOW_STATE: lights = 3'b010;   // YELLOW ON, others OFF
            default: lights = 3'b100;        // Default to RED
        endcase
    end

endmodule

// Testbench for traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    wire [2:0] lights;
    
    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .lights(lights)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period (5ns if using ns as time unit)
    end
    
    // Stimulus
    initial begin
        // Initialize
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for several cycles
        #100000;
        
        $display("Simulation completed");
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | Reset: %b | Lights: %b (R=%b, Y=%b, G=%b)", 
                 $time, reset, lights, lights[2], lights[1], lights[0]);
    end

endmodule