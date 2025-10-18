package Math_Package is
   -- Function to add two numbers
   function Add(A, B : Integer) return Integer;
   
   -- Function to subtract two numbers
   function Subtract(A, B : Integer) return Integer;
   
   -- Function to multiply two numbers
   function Multiply(A, B : Integer) return Integer;
   
   -- Function to divide two numbers
   function Divide(A, B : Integer) return Float;
   
   -- Function to calculate power
   function Power(Base : Integer; Exponent : Integer) return Integer;
   
   -- Function to calculate square root (integer approximation)
   function Sqrt(Value : Integer) return Integer;
end Math_Package;

package body Math_Package is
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
   
   function Divide(A, B : Integer) return Float is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return Float(A) / Float(B);
   end Divide;
   
   function Power(Base : Integer; Exponent : Integer) return Integer is
      Result : Integer := 1;
      Temp_Base : Integer := Base;
      Temp_Exponent : Integer := Exponent;
   begin
      if Exponent < 0 then
         raise Constraint_Error with "Negative exponents not supported";
      end if;
      
      for I in 1..Exponent loop
         Result := Result * Temp_Base;
      end loop;
      return Result;
   end Power;
   
   function Sqrt(Value : Integer) return Integer is
      X : Float := Float(Value);
      Y : Float;
   begin
      if Value < 0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      if Value = 0 or Value = 1 then
         return Value;
      end if;
      
      -- Newton's method for finding square root
      Y := (X + 1.0) / 2.0;
      for I in 1..10 loop -- 10 iterations should be enough
         Y := 0.5 * (Y + X / Y);
      end loop;
      
      return Integer(Y);
   end Sqrt;
end Math_Package;