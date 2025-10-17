package body Math_Pkg_rbbrzn6r1TPt is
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
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      Abs_Exponent : Natural := Natural(abs Exponent);
   begin
      for I in 1 .. Abs_Exponent loop
         Result := Result * Base;
      end loop;
      
      if Exponent < 0.0 then
         Result := 1.0 / Result;
      end if;
      
      return Result;
   end Power;
   
   function Square_Root(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.00001;
      New_X : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      if Value = 0.0 then
         return 0.0;
      end if;
      
      loop
         New_X := 0.5 * (X + Value / X);
         exit when abs(New_X - X) < Tolerance;
         X := New_X;
      end loop;
      
      return New_X;
   end Square_Root;
   
   function Absolute_Value(Value : Float) return Float is
   begin
      if Value >= 0.0 then
         return Value;
      else
         return -Value;
      end if;
   end Absolute_Value;
end Math_Pkg_rbbrzn6r1TPt;