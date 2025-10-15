package body Math_Pkg is
   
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
      Exp    : Integer := Integer(Exponent);
   begin
      if Exponent = 0.0 then
         return 1.0;
      elsif Exponent = Float(Exp) and then Exp >= 0 then
         -- Integer positive exponent
         for I in 1 .. Exp loop
            Result := Result * Base;
         end loop;
         return Result;
      else
         -- For negative or fractional exponents, we would need more complex implementation
         -- This is a simplified version
         raise Program_Error with "Power function only supports positive integer exponents in this implementation";
      end if;
   end Power;
   
   function Sqrt(Value : Float) return Float is
      X      : Float := Value;
      Temp   : Float;
      Tolerance : constant Float := 0.000001;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      else
         loop
            Temp := X;
            X := 0.5 * (X + Value / X);  -- Newton's method
            exit when abs(X - Temp) < Tolerance;
         end loop;
         return X;
      end if;
   end Sqrt;
   
   function Max(A, B : Float) return Float is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min(A, B : Float) return Float is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;

end Math_Pkg;