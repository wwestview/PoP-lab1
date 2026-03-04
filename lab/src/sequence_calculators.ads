package Sequence_Calculators is
   
   task type Calculator is
      entry Start (Id : Integer; Step_Value : Integer; Target_Duration_Sec : Integer);
      entry Stop;
   end Calculator;

end Sequence_Calculators;