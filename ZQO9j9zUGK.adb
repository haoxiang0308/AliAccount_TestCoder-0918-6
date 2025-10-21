with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;
with Ada.Calendar;

procedure ZQO9j9zUGK is
   Stop_Flag : Boolean := False;

   task type Printer_Task(Id : Integer);
   
   task body Printer_Task is
      Random_Generator : Ada.Numerics.Float_Random.Generator;
      My_Id : Integer := Id;
      Wait_Time : Float;
      use Ada.Calendar;
      Start_Time : Time := Clock;
   begin
      Ada.Numerics.Float_Random.Reset(Random_Generator);
      
      for I in 1..5 loop
         -- Generate a random wait time to simulate different execution speeds
         Wait_Time := Ada.Numerics.Float_Random.Random(Random_Generator) * 2.0;
         
         delay Wait_Time;
         
         if not Stop_Flag then
            Put_Line("Task " & Integer'Image(My_Id) & " - Message " & Integer'Image(I));
         end if;
      end loop;
   exception
      when others =>
         Put_Line("Task " & Integer'Image(My_Id) & " encountered an error.");
   end Printer_Task;

   Task_1 : Printer_Task(1);
   Task_2 : Printer_Task(2);
   Task_3 : Printer_Task(3);
   Task_4 : Printer_Task(4);

begin
   Put_Line("Starting parallel tasks...");
   
   -- Wait for all tasks to complete
   delay 15.0;  -- Wait for up to 15 seconds
   
   Put_Line("Program completed.");
end ZQO9j9zUGK;