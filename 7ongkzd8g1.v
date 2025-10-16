// Testbench for D-Flip-Flop module
`timescale 1ns/1ps

module d_flipflop_tb;

    // Inputs
    reg clk;
    reg reset;
    reg d;
    
    // Outputs
    wire q;
    wire q_bar;

    // Instantiate the D-Flip-Flop module
    d_flipflop uut (
        .clk(clk),
        .reset(reset),
        .d(d),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation - 10ns period
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // Toggle every 5ns to get 10ns period
    end

    // Test sequence
    initial begin
        // Initialize signals
        reset = 1;
        d = 0;
        
        // Apply reset
        #10;
        $display("Time: %0t ns - Reset applied, q = %b, q_bar = %b", $time, q, q_bar);
        
        // Release reset
        reset = 0;
        #10;
        $display("Time: %0t ns - Reset released, q = %b, q_bar = %b", $time, q, q_bar);
        
        // Test with d = 0
        d = 0;
        #20;
        $display("Time: %0t ns - d = 0, q = %b, q_bar = %b", $time, q, q_bar);
        
        // Test with d = 1
        d = 1;
        #20;
        $display("Time: %0t ns - d = 1, q = %b, q_bar = %b", $time, q, q_bar);
        
        // Test with d = 0 again
        d = 0;
        #20;
        $display("Time: %0t ns - d = 0, q = %b, q_bar = %b", $time, q, q_bar);
        
        // Test with d = 1 again
        d = 1;
        #20;
        $display("Time: %0t ns - d = 1, q = %b, q_bar = %b", $time, q, q_bar);
        
        // Final display
        #10;
        $display("Test completed at time %0t ns", $time);
        $finish;
    end

    // Monitor outputs
    initial begin
        $monitor("Time: %0t ns | clk = %b, reset = %b, d = %b, q = %b, q_bar = %b", 
                 $time, clk, reset, d, q, q_bar);
    end

endmodule