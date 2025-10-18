// Traffic Light Controller using Finite State Machine
// Designed for a simple intersection with North-South and East-West roads

module traffic_light_controller (
    input clk,           // System clock
    input reset,         // System reset
    output reg [2:0] ns_light,  // North-South light (Red=3'b100, Yellow=3'b010, Green=3'b001)
    output reg [2:0] ew_light   // East-West light (Red=3'b100, Yellow=3'b010, Green=3'b001)
);

    // Define states
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,    // North-South green, East-West red
              NS_YELLOW = 3'b010,   // North-South yellow, East-West red
              EW_GREEN = 3'b011,    // East-West green, North-South red
              EW_YELLOW = 3'b100;   // East-West yellow, North-South red

    reg [2:0] current_state, next_state;
    
    // Timer for state duration
    reg [19:0] timer;  // 20-bit counter for timing
    parameter NS_GREEN_TIME = 20'd5000000,  // 5 seconds at 10MHz clock
              NS_YELLOW_TIME = 20'd2000000, // 2 seconds at 10MHz clock
              EW_GREEN_TIME = 20'd5000000,  // 5 seconds at 10MHz clock
              EW_YELLOW_TIME = 20'd2000000; // 2 seconds at 10MHz clock

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Timer logic - increments when in active states
    always @(posedge clk or posedge reset) begin
        if (reset)
            timer <= 20'b0;
        else if (current_state == IDLE)
            timer <= 20'b0;
        else if ((current_state == NS_GREEN && timer < NS_GREEN_TIME) ||
                 (current_state == NS_YELLOW && timer < NS_YELLOW_TIME) ||
                 (current_state == EW_GREEN && timer < EW_GREEN_TIME) ||
                 (current_state == EW_YELLOW && timer < EW_YELLOW_TIME))
            timer <= timer + 1'b1;
        else
            timer <= 20'b0;  // Reset timer when state time is up
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: 
                if (!reset)
                    next_state = NS_GREEN;
                else
                    next_state = IDLE;
                    
            NS_GREEN:
                if (timer >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
                    
            NS_YELLOW:
                if (timer >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
                    
            EW_GREEN:
                if (timer >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
                    
            EW_YELLOW:
                if (timer >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
                    
            default:
                next_state = IDLE;
        endcase
    end

    // Output logic
    always @(*) begin
        case (current_state)
            IDLE: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b100;  // Red
            end
            NS_GREEN: begin
                ns_light = 3'b001;  // Green
                ew_light = 3'b100;  // Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // Yellow
                ew_light = 3'b100;  // Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b001;  // Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b010;  // Yellow
            end
            default: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b100;  // Red
            end
        endcase
    end

endmodule