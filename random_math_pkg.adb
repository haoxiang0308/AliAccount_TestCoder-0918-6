-- Тело пакета Ada для математических операций
package body Random_Math_Pkg is
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;

   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;

   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;

   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;

   function Power(Base, Exponent : Integer) return Integer is
      Result : Integer := 1;
      Temp_Exponent : Integer := Exponent;
   begin
      if Exponent < 0 then
         raise Constraint_Error with "Negative exponent not supported";
      end if;
      
      while Temp_Exponent > 0 loop
         Result := Result * Base;
         Temp_Exponent := Temp_Exponent - 1;
      end loop;
      return Result;
   end Power;
end Random_Math_Pkg;