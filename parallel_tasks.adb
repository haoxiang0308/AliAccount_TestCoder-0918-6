with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification; 

procedure Parallel_Tasks is

   task type Printer_Task;
   task body Printer_Task is
   begin
      for I in 1..5 loop
         Put_Line("Task - Message " & Integer'Image(I));
         delay 0.1;  -- 短暂延迟以允许其他任务运行
      end loop;
   end Printer_Task;

   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 主任务等待一段时间以允许其他任务完成
   delay 1.0;
   
   Put_Line("All tasks completed.");
end Parallel_Tasks;