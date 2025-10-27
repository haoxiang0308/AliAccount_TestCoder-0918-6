// Testbench for D-Flip Flop
`timescale 1ns/1ps

module dff_testbench;
  
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D-Flip Flop module
  d_flip_flop uut (
    .clk(clk),
    .reset(reset),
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
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    $display("Time: %0t ns, Reset=1, D=%b, Q=%b, Q_bar=%b", $time, d, q, q_bar);
    
    // Release reset
    reset = 0;
    #10;
    $display("Time: %0t ns, Reset=0, D=0, Q=%b, Q_bar=%b", $time, q, q_bar);
    
    // Test with D=0
    d = 0;
    @(posedge clk);
    $display("Time: %0t ns, After posedge clk, D=0, Q=%b, Q_bar=%b", $time, q, q_bar);
    
    // Test with D=1
    d = 1;
    @(posedge clk);
    $display("Time: %0t ns, After posedge clk, D=1, Q=%b, Q_bar=%b", $time, q, q_bar);
    
    // Test with D=0 again
    d = 0;
    @(posedge clk);
    $display("Time: %0t ns, After posedge clk, D=0, Q=%b, Q_bar=%b", $time, q, q_bar);
    
    // Test with reset again
    reset = 1;
    @(posedge clk);
    $display("Time: %0t ns, Reset=1, D=0, Q=%b, Q_bar=%b", $time, q, q_bar);
    
    // Release reset and continue
    reset = 0;
    @(posedge clk);
    $display("Time: %0t ns, Reset=0, D=0, Q=%b, Q_bar=%b", $time, q, q_bar);
    
    // Finish simulation
    #50;
    $finish;
  end
  
endmodule

// Example D-Flip Flop module (if not already defined elsewhere)
module d_flip_flop (
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_bar
);

  assign q_bar = ~q;

  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end

endmodule