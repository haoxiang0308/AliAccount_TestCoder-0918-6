// Тестовая плата Verilog для D-триггера
module dff_testbench;
  
  // Объявление сигналов
  reg clk;
  reg rst;
  reg d;
  wire q;
  
  // Инстанс D-триггера (предполагается, что модуль d_flip_flop уже существует)
  d_flip_flop uut (
    .clk(clk),
    .rst(rst),
    .d(d),
    .q(q)
  );
  
  // Генерация тактового сигнала
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Тактовый сигнал с периодом 10
  end
  
  // Тестирование
  initial begin
    // Инициализация
    rst = 1;
    d = 0;
    #10;
    
    // Сброс
    rst = 0;
    #10;
    
    // Тест 1: D = 0
    d = 0;
    #20;
    
    // Тест 2: D = 1
    d = 1;
    #20;
    
    // Тест 3: Переключение D
    d = 0;
    #20;
    d = 1;
    #20;
    
    // Завершение
    $finish;
  end
  
  // Мониторинг сигналов
  initial begin
    $monitor("Time: %0t, CLK: %b, RST: %b, D: %b, Q: %b", $time, clk, rst, d, q);
  end

endmodule