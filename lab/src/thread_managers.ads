package Thread_Managers is
   
   type Duration_Array is array (Positive range <>) of Integer;
   
   procedure Start_Processing (Step_Value : Integer; Durations : Duration_Array);

end Thread_Managers;