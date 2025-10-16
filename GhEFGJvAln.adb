-- Ada package for mathematical operations
package body Math_Operations is

   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;

   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;

   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;

   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Division_By_Zero;
      end if;
      return A / B;
   end Divide;

   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      I : Integer;
   begin
      if Exponent = 0.0 then
         return 1.0;
      elsif Exponent > 0.0 then
         for I in 1 .. Integer(Exponent) loop
            Result := Result * Base;
         end loop;
      else -- Negative exponent
         for I in 1 .. abs(Integer(Exponent)) loop
            Result := Result * Base;
         end loop;
         Result := 1.0 / Result;
      end if;
      return Result;
   end Power;

   function Square_Root(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.0001;
      Temp : Float;
   begin
      if Value <= 0.0 then
         raise Invalid_Input;
      end if;
      
      loop
         Temp := X;
         X := 0.5 * (X + Value / X);  -- Newton's method
         exit when abs(X - Temp) < Tolerance;
      end loop;
      
      return X;
   end Square_Root;

end Math_Operations;