with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Task_Parallel_Example is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Int;
   
   -- Generator for random delays
   Gen: Random_Int.Generator;

   -- Declare task type
   task type Message_Printer (ID: Integer) is
      entry Start(Message: in String);
   end Message_Printer;

   -- Task body definition
   task body Message_Printer is
      Local_Message: String(1..100); -- Fixed size string
      Message_Length: Natural;
      Delay_Time: Integer;
   begin
      accept Start(Message: in String) do
         Message_Length := Message'Length;
         Local_Message(1..Message_Length) := Message;
      end Start;
      for I in 1..3 loop
         -- Generate a random delay to make the parallelism more visible
         Delay_Time := Random(Gen) mod 2000 + 100; -- 100ms to 2100ms
         delay Duration(Delay_Time) / 1000.0; -- Convert to seconds
         
         Put_Line("Task " & Integer'Image(ID) & " - Iteration" & Integer'Image(I) & ": " & Local_Message(1..Message_Length));
      end loop;
   exception
      when others =>
         Put_Line("Task " & Integer'Image(ID) & " encountered an error.");
   end Message_Printer;

   -- Declare instances of the task
   Task1: Message_Printer(1);
   Task2: Message_Printer(2);
   Task3: Message_Printer(3);
   Task4: Message_Printer(4);
   Task5: Message_Printer(5);

begin
   Put_Line("Starting parallel tasks...");
   
   -- Start all tasks with their messages
   Task1.Start("Hello from Task 1!");
   Task2.Start("Greetings from Task 2!");
   Task3.Start("Message from Task 3!");
   Task4.Start("Parallel message from Task 4!");
   Task5.Start("Concurrent message from Task 5!");
   
   Put_Line("All tasks started. Waiting for completion...");
   
   -- The main procedure will wait for all tasks to complete before terminating
   Put_Line("All tasks completed. Program ending.");
end Task_Parallel_Example;