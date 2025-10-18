// Тестовая плата для D-триггера
module d_flipflop_test;
    reg clk;
    reg reset;
    reg d;
    wire q, q_bar;

    // Инстанс D-триггера (предполагаем, что модуль называется d_flipflop)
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
        forever #5 clk = ~clk; // Тактовая частота 100 МГц (период 10 нс, половина - 5)
    end

    // Тестирование
    initial begin
        // Инициализация
        reset = 1;
        d = 0;
        #10;
        reset = 0; // Сброс released
        #10;

        // Тест 1: d = 0
        d = 0;
        #20; // Ждем 2 такта

        // Тест 2: d = 1
        d = 1;
        #20; // Ждем 2 такта

        // Тест 3: переключение d
        d = 0;
        #20;
        d = 1;
        #20;
        d = 0;
        #20;

        // Завершение
        $finish;
    end

    // Мониторинг сигналов
    initial begin
        $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
                 $time, clk, reset, d, q, q_bar);
    end
endmodule