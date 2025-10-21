// Testbench for D Flip-Flop
`timescale 1ns/1ps

module dff_testbench;
  
  // D Flip-Flop inputs and outputs
  reg clk;
  reg rst_n;
  reg d;
  wire q;
  
  // Instantiate the D Flip-Flop module
  // Note: This assumes the DFF module is named 'dff' with inputs clk, rst_n, d and output q
  dff uut (
    .clk(clk),
    .rst_n(rst_n),
    .d(d),
    .q(q)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10ns period (5ns high, 5ns low)
  end
  
  // Test sequence
  initial begin
    // Initialize signals
    rst_n = 0;
    d = 0;
    
    // Reset the DFF
    #15;
    rst_n = 1;
    
    // Apply test vectors
    #10 d = 1;
    #20 d = 0;
    #20 d = 1;
    #20 d = 0;
    #20 d = 1;
    
    // End simulation
    #20 $finish;
  end
  
  // Monitor signals
  initial begin
    $monitor("Time: %0t | CLK: %b | RST_N: %b | D: %b | Q: %b", $time, clk, rst_n, d, q);
  end

endmodule