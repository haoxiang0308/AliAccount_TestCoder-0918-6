// Traffic Light Controller using Finite State Machine
// Controls a simple traffic light system with North-South and East-West directions
// States: Green_NS, Yellow_NS, Green_EW, Yellow_EW

module traffic_light_controller (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South light: [2]=Red, [1]=Yellow, [0]=Green
    output reg [2:0] ew_light   // East-West light: [2]=Red, [1]=Yellow, [0]=Green
);

    // Define states
    parameter GREEN_NS  = 3'b000;
    parameter YELLOW_NS = 3'b001;
    parameter GREEN_EW  = 3'b010;
    parameter YELLOW_EW = 3'b011;
    
    // Internal state register
    reg [2:0] current_state, next_state;
    
    // Timer for controlling light durations
    reg [23:0] timer;  // 24-bit timer for longer duration
    parameter GREEN_TIME = 24'd5000000;  // Time for green light (adjust as needed)
    parameter YELLOW_TIME = 24'd1000000; // Time for yellow light (adjust as needed)
    
    // State register (clocked)
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= GREEN_NS;
            timer <= 24'd0;
        end else begin
            if (current_state != next_state) begin
                current_state <= next_state;
                timer <= 24'd0;  // Reset timer when state changes
            end else begin
                timer <= timer + 1;  // Increment timer
            end
        end
    end
    
    // Next state logic
    always @(*) begin
        case (current_state)
            GREEN_NS: 
                if (timer >= GREEN_TIME)
                    next_state = YELLOW_NS;
                else
                    next_state = GREEN_NS;
                    
            YELLOW_NS:
                if (timer >= YELLOW_TIME)
                    next_state = GREEN_EW;
                else
                    next_state = YELLOW_NS;
                    
            GREEN_EW:
                if (timer >= GREEN_TIME)
                    next_state = YELLOW_EW;
                else
                    next_state = GREEN_EW;
                    
            YELLOW_EW:
                if (timer >= YELLOW_TIME)
                    next_state = GREEN_NS;
                else
                    next_state = YELLOW_EW;
                    
            default: next_state = GREEN_NS;
        endcase
    end
    
    // Output logic - determine light states based on current state
    always @(*) begin
        case (current_state)
            GREEN_NS: begin
                ns_light = 3'b001;  // Green for North-South
                ew_light = 3'b100;  // Red for East-West
            end
            YELLOW_NS: begin
                ns_light = 3'b010;  // Yellow for North-South
                ew_light = 3'b100;  // Red for East-West
            end
            GREEN_EW: begin
                ns_light = 3'b100;  // Red for North-South
                ew_light = 3'b001;  // Green for East-West
            end
            YELLOW_EW: begin
                ns_light = 3'b100;  // Red for North-South
                ew_light = 3'b010;  // Yellow for East-West
            end
            default: begin
                ns_light = 3'b100;  // Safe state: Red for NS
                ew_light = 3'b100;  // Safe state: Red for EW
            end
        endcase
    end
    
endmodule

// Testbench for the traffic light controller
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
    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time unit clock period
    end
    
    initial begin
        $display("Time, NS_Light, EW_Light, NS_Decode, EW_Decode");
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #100000000;
        $finish;
    end
    
    // Monitor outputs
    always @(posedge clk) begin
        if (!reset) begin
            $display("%0t, NS=%b, EW=%b, NS=%s, EW=%s", 
                     $time, 
                     ns_light, ew_light,
                     ns_light == 3'b001 ? "Green" : 
                     ns_light == 3'b010 ? "Yellow" : "Red",
                     ew_light == 3'b001 ? "Green" : 
                     ew_light == 3'b010 ? "Yellow" : "Red");
        end
    end
    
endmodule