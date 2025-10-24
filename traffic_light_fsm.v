// Traffic Light Controller using Finite State Machine
module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] NS_light,  // North-South lights [Red, Yellow, Green]
    output reg [2:0] EW_light   // East-West lights [Red, Yellow, Green]
);

// Define states
parameter IDLE = 3'b000,
          NS_GREEN = 3'b001,   // North-South Green, East-West Red
          NS_YELLOW = 3'b010,  // North-South Yellow, East-West Red
          EW_GREEN = 3'b011,   // North-South Red, East-West Green
          EW_YELLOW = 3'b100;  // North-South Red, East-West Yellow

reg [2:0] current_state, next_state;
reg [23:0] counter;  // Counter for timing (24-bit counter)
parameter COUNT_MAX = 24'd25000000; // 25 million counts for 1 second at 25MHz
parameter YELLOW_TIME = 24'd5000000; // 0.5 seconds for yellow light
parameter GREEN_TIME = 24'd15000000; // 1.5 seconds for green light

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        counter <= 24'd0;
    end else begin
        current_state <= next_state;
        if (current_state != next_state) begin
            counter <= 24'd0;  // Reset counter when changing states
        end else begin
            counter <= counter + 24'd1;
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
            if (counter >= GREEN_TIME) next_state = NS_YELLOW;
            else next_state = NS_GREEN;
            
        NS_YELLOW:
            if (counter >= YELLOW_TIME) next_state = EW_GREEN;
            else next_state = NS_YELLOW;
            
        EW_GREEN:
            if (counter >= GREEN_TIME) next_state = EW_YELLOW;
            else next_state = EW_GREEN;
            
        EW_YELLOW:
            if (counter >= YELLOW_TIME) next_state = NS_GREEN;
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

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk, reset;
    wire [2:0] NS_light, EW_light;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .NS_light(NS_light),
        .EW_light(EW_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 20ns period (50MHz clock)
    end
    
    // Stimulus
    initial begin
        $display("Time, NS_light, EW_light");
        $monitor("%0t, NS: %b, EW: %b", $time, NS_light, EW_light);
        
        reset = 1;
        #50;
        reset = 0;
        
        #5000;  // Run for some time to see state transitions
        $finish;
    end
    
endmodule