package body Math_Pkg is
   function Add (A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;
   
   function Subtract (A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;
   
   function Multiply (A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;
   
   function Divide (A, B : Integer) return Float is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return Float(A) / Float(B);
   end Divide;
   
   function Power (Base : Integer; Exponent : Integer) return Integer is
      Result : Integer := 1;
   begin
      if Exponent < 0 then
         raise Constraint_Error with "Negative exponents not supported in integer power";
      end if;
      
      for I in 1 .. Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;
   
   function Factorial (N : Integer) return Integer is
      Result : Integer := 1;
   begin
      if N < 0 then
         raise Constraint_Error with "Factorial not defined for negative numbers";
      end if;
      
      for I in 1 .. N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;
end Math_Pkg;