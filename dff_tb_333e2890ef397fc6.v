// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  // D Flip-Flop inputs and outputs
  reg clk, rst, d;
  wire q, q_bar;
  
  // Instantiate the D Flip-Flop module
  // Assuming the DFF module is named 'dff' with inputs clk, rst, d and outputs q, q_bar
  dff uut (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    rst = 1;
    d = 0;
    
    // Reset the flip-flop
    #10;
    rst = 0;
    
    // Test different input combinations
    #10 d = 1;
    #20 d = 0;
    #20 d = 1;
    #20 d = 0;
    
    // Test with reset
    #10 rst = 1;
    #10 rst = 0;
    #10 d = 1;
    #20 d = 0;
    
    // End simulation
    #20 $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK: %b RST: %b D: %b | Q: %b Q_BAR: %b", 
             $time, clk, rst, d, q, q_bar);
  end
endmodule