// Тестовая плата для D-триггера
module test_d_flipflop;
  
  // Объявление сигналов
  reg clk;
  reg reset;
  reg d;
  wire q;
  wire q_bar;
  
  // Инстанс D-триггера (предполагаем, что модуль D-триггера называется d_flipflop)
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Генерация тактового сигнала
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // Тактовый сигнал с периодом 10
  end
  
  // Тестирование
  initial begin
    // Инициализация сигналов
    reset = 1;
    d = 0;
    #10;
    
    reset = 0; // Сброс released
    #10;
    
    d = 1; // Установка D в 1
    #20;
    
    d = 0; // Установка D в 0
    #20;
    
    d = 1; // Установка D в 1
    #20;
    
    $finish; // Завершение симуляции
  end
  
  // Отслеживание сигналов
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_bar: %b", 
             $time, clk, reset, d, q, q_bar);
  end

endmodule