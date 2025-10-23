with Ada.Text_IO; use Ada.Text_IO;

procedure Parallel_Message_Print is

   task Task1;
   task Task2;
   task Task3;

   task body Task1 is
   begin
      for I in 1..5 loop
         Put_Line("Task 1: Message " & Integer'Image(I));
         delay 0.5;
      end loop;
   end Task1;

   task body Task2 is
   begin
      for I in 1..5 loop
         Put_Line("Task 2: Message " & Integer'Image(I));
         delay 0.7;
      end loop;
   end Task2;

   task body Task3 is
   begin
      for I in 1..3 loop
         Put_Line("Task 3: Message " & Integer'Image(I));
         delay 1.0;
      end loop;
   end Task3;

begin
   Put_Line("Main program started");
   
   -- 主程序等待所有任务完成
   delay 5.0;
   
   Put_Line("Main program ending");
end Parallel_Message_Print;