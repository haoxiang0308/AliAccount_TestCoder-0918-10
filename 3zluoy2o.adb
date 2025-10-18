with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;
with Ada.Calendar;
with Ada.Calendar.Formatting;
with Ada.Delay;

procedure Parallel_Print is
   -- 任务类型定义
   task type Printer_Task;
   
   -- 任务类型的具体实现
   task body Printer_Task is
      Task_Id : Integer := 0;
      Rand_Gen : Ada.Numerics.Float_Random.Generator;
      Delay_Time : Float := 0.0;
   begin
      -- 获取任务ID
      Task_Id := Printer_Task'Identity;
      
      -- 初始化随机数生成器
      Ada.Numerics.Float_Random.Reset(Rand_Gen);
      
      for I in 1..5 loop
         -- 生成随机延迟时间
         Delay_Time := Ada.Numerics.Float_Random.Random(Rand_Gen) * 2.0; -- 最多延迟2秒
         
         -- 打印消息
         Put_Line("Task " & Integer'Image(Task_Id) & " - Message " & Integer'Image(I) & 
                  " at " & Ada.Calendar.Formatting.Image(Ada.Calendar.Clock));
         
         -- 延迟一段时间
         delay Duration(Delay_Time);
      end loop;
      
      Put_Line("Task " & Integer'Image(Task_Id) & " completed.");
   end Printer_Task;
   
   -- 创建多个任务实例
   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 主任务等待所有子任务完成
   null; -- 实际上任务会自动运行
end Parallel_Print;