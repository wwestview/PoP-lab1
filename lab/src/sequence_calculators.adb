with Ada.Text_IO;
with Ada.Strings;
with Ada.Strings.Fixed;

package body Sequence_Calculators is

   task body Calculator is
      My_Id : Integer;
      My_Step : Integer;
      My_Duration : Integer;
      Sum : Long_Long_Integer := 0;
      Elements_Count : Long_Long_Integer := 0;
   begin
      accept Start (Id : Integer; Step_Value : Integer; Target_Duration_Sec : Integer) do
         My_Id := Id;
         My_Step := Step_Value;
         My_Duration := Target_Duration_Sec;
      end Start;

      loop
         select
            accept Stop;
            exit; 
         else
            Sum := Sum + Long_Long_Integer(My_Step);
            Elements_Count := Elements_Count + 1;
         end select;
      end loop;

      Ada.Text_IO.Put_Line 
        (Ada.Strings.Fixed.Trim(Integer'Image(My_Id), Ada.Strings.Left) & " - " &
         Ada.Strings.Fixed.Trim(Long_Long_Integer'Image(Sum), Ada.Strings.Left) & ", " &
         Ada.Strings.Fixed.Trim(Long_Long_Integer'Image(Elements_Count), Ada.Strings.Left));
         
   end Calculator;

end Sequence_Calculators;