with Ada.Text_IO;
with Ada.Real_Time; use Ada.Real_Time;
with Sequence_Calculators; use Sequence_Calculators;

package body Thread_Managers is

   type Calculator_Access is access Calculator;
   type Calculator_Array is array (Positive range <>) of Calculator_Access;
   type Boolean_Array is array (Positive range <>) of Boolean;

   procedure Start_Processing (Step_Value : Integer; Durations : Duration_Array) is
      Num_Threads : constant Integer := Durations'Length;
      Calcs : Calculator_Array (1 .. Num_Threads);
      
      Stopped : Boolean_Array (1 .. Num_Threads) := (others => False);
      
      Start_Time : Time;
      Elapsed : Time_Span;
      Stopped_Count : Integer := 0;
   begin
      Ada.Text_IO.Put_Line ("");
      Ada.Text_IO.Put_Line ("[System] Threads have been started. Waiting for results...");
      Ada.Text_IO.Put_Line ("");

      for I in 1 .. Num_Threads loop
         Calcs(I) := new Calculator;
         Calcs(I).Start (I, Step_Value, Durations(I));
      end loop;

      Start_Time := Clock;

      while Stopped_Count < Num_Threads loop
         Elapsed := Clock - Start_Time; 

         for I in 1 .. Num_Threads loop
            if not Stopped(I) then
               if To_Duration(Elapsed) >= Standard.Duration(Durations(I)) then
                  Calcs(I).Stop;
                  Stopped(I) := True;
                  Stopped_Count := Stopped_Count + 1;
               end if;
            end if;
         end loop;

         delay 0.05;       end loop;
   end Start_Processing;

end Thread_Managers;