// Testbench for Traffic Light Controller
module traffic_light_tb;

    reg clk;
    reg reset;
    wire [2:0] ns_light;
    wire [2:0] ew_light;

    // Instantiate the traffic light controller
    traffic_light_controller uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period (50MHz if time units are ns)
    end

    // Test sequence
    initial begin
        $display("Time\tNS_Light\tEW_Light\tState Description");
        $monitor("%0t\t%b\t\t%b\t", $time, ns_light, ew_light);
        
        // Initialize
        reset = 1;
        #20;
        reset = 0;
        
        // Run for a period to see multiple cycles
        #15000000;  // Run for longer to see full cycles
        
        // End simulation
        $finish;
    end

endmodule