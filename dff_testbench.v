// Testbench for D-FlipFlop
module dff_testbench;

  // Inputs
  reg D;
  reg CLK;
  reg RST;
  
  // Outputs
  wire Q;
  wire Q_N;

  // Instantiate the D-FlipFlop module
  dff uut (
    .D(D),
    .CLK(CLK),
    .RST(RST),
    .Q(Q),
    .Q_N(Q_N)
  );

  // Clock generation - 10 time units period
  initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;
  end

  // Test sequence
  initial begin
    // Initialize signals
    D = 0;
    RST = 1;
    
    // Reset the flip-flop
    #10;
    RST = 0;
    
    // Test sequence
    #10;
    D = 1;
    #20;
    D = 0;
    #20;
    D = 1;
    #20;
    RST = 1;  // Reset
    #10;
    RST = 0;
    #20;
    D = 1;
    #20;
    
    // Finish simulation
    $finish;
  end

  // Monitor outputs
  initial begin
    $monitor("Time: %0t | D: %b | CLK: %b | RST: %b | Q: %b | Q_N: %b", 
             $time, D, CLK, RST, Q, Q_N);
  end

endmodule