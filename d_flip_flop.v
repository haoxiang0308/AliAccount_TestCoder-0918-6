// Модуль D-триггера на Verilog
module d_flip_flop(
  input clk,
  input rst,
  input d,
  output reg q
);

  // Процесс срабатывания по положительному фронту тактового сигнала
  always @(posedge clk or posedge rst) begin
    if (rst)
      q <= 0;        // Сброс в 0 при активном сигнале сброса
    else
      q <= d;        // Запоминание значения D на выходе Q
  end

endmodule