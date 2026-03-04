with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Thread_Managers; use Thread_Managers;

procedure Main is
   Max_Threads : constant Integer := 100; 
   Durations : Duration_Array (1 .. Max_Threads);
   Count : Integer := 0;
   Step : Integer;
begin
   Put_Line ("Enter the lifetime of each thread in seconds, separated by spaces:");
   Put ("(Type 0 at the end to finish input): ");

   loop
      Get (Durations (Count + 1));
      exit when Durations (Count + 1) = 0;
      Count := Count + 1;
   end loop;

   Put ("Enter the step for the numerical sequence: ");
   Get (Step);

   if Count > 0 then
      Thread_Managers.Start_Processing (Step, Durations (1 .. Count));
   else
      Put_Line ("No threads were specified.");
   end if;

   Put_Line ("");
   Put_Line ("[System] All threads have completed their tasks.");
end Main;