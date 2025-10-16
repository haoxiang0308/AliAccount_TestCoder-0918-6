-- Ada package for mathematical operations
package body Math_Pkg is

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

   function Power(Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
   begin
      for I in 1 .. Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;

   function Square_Root(X : Float) return Float is
      Guess : Float := X;
      Tolerance : constant Float := 0.00001;
      Iterations : constant Natural := 100;
      New_Guess : Float;
   begin
      if X < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      for I in 1 .. Iterations loop
         New_Guess := 0.5 * (Guess + X / Guess);
         if abs(New_Guess - Guess) < Tolerance then
            return New_Guess;
         end if;
         Guess := New_Guess;
      end loop;
      
      return Guess;
   end Square_Root;

end Math_Pkg;