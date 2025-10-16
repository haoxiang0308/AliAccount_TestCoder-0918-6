// Traffic Light Controller using Finite State Machine
// This module implements a simple traffic light controller with 4 states:
// - RED (for main road)
// - GREEN (for main road)
// - YELLOW (for main road)
// - RED2 (for cross road)
// - GREEN2 (for cross road)
// - YELLOW2 (for cross road)

module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] main_road_light,  // Red=100, Yellow=010, Green=001
    output reg [2:0] cross_road_light  // Red=100, Yellow=010, Green=001
);

    // Define states
    parameter RED      = 3'b000;
    parameter GREEN    = 3'b001;
    parameter YELLOW   = 3'b010;
    parameter RED2     = 3'b011;
    parameter GREEN2   = 3'b100;
    parameter YELLOW2  = 3'b101;

    // State register
    reg [2:0] current_state, next_state;

    // Timing parameters (in clock cycles)
    parameter T_RED      = 30;  // 30 cycles for red light
    parameter T_GREEN    = 20;  // 20 cycles for green light
    parameter T_YELLOW   = 5;   // 5 cycles for yellow light

    // Counter for timing
    reg [5:0] counter;

    // State register (synchronous)
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= RED;
            counter <= 0;
        end
        else begin
            current_state <= next_state;
            if (current_state != next_state) begin
                counter <= 0;
            end
            else begin
                counter <= counter + 1;
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            RED: begin
                if (counter >= T_RED - 1)
                    next_state = GREEN;
                else
                    next_state = RED;
            end
            GREEN: begin
                if (counter >= T_GREEN - 1)
                    next_state = YELLOW;
                else
                    next_state = GREEN;
            end
            YELLOW: begin
                if (counter >= T_YELLOW - 1)
                    next_state = RED2;
                else
                    next_state = YELLOW;
            end
            RED2: begin
                if (counter >= T_RED - 1)
                    next_state = GREEN2;
                else
                    next_state = RED2;
            end
            GREEN2: begin
                if (counter >= T_GREEN - 1)
                    next_state = YELLOW2;
                else
                    next_state = GREEN2;
            end
            YELLOW2: begin
                if (counter >= T_YELLOW - 1)
                    next_state = RED;
                else
                    next_state = YELLOW2;
            end
            default: next_state = RED;
        endcase
    end

    // Output logic
    always @(*) begin
        case (current_state)
            RED: begin
                main_road_light = 3'b100;   // Red
                cross_road_light = 3'b001;  // Green
            end
            GREEN: begin
                main_road_light = 3'b001;   // Green
                cross_road_light = 3'b100;  // Red
            end
            YELLOW: begin
                main_road_light = 3'b010;   // Yellow
                cross_road_light = 3'b100;  // Red
            end
            RED2: begin
                main_road_light = 3'b100;   // Red
                cross_road_light = 3'b100;  // Red
            end
            GREEN2: begin
                main_road_light = 3'b100;   // Red
                cross_road_light = 3'b001;  // Green
            end
            YELLOW2: begin
                main_road_light = 3'b100;   // Red
                cross_road_light = 3'b010;  // Yellow
            end
            default: begin
                main_road_light = 3'b100;   // Red
                cross_road_light = 3'b100;  // Red
            end
        endcase
    end

endmodule

// Testbench for traffic light FSM
module tb_traffic_light_fsm;
    reg clk, reset;
    wire [2:0] main_road_light, cross_road_light;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .main_road_light(main_road_light),
        .cross_road_light(cross_road_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Test sequence
    initial begin
        $display("Time, Main Light, Cross Light");
        $monitor("%0t, %b, %b", $time, main_road_light, cross_road_light);
        
        reset = 1;
        #10;
        reset = 0;
        
        #300;  // Run for several cycles to see state transitions
        $finish;
    end
endmodule