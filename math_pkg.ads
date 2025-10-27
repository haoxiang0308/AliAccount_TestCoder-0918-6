package Math_Pkg is
   -- Function to add two numbers
   function Add (A, B : Integer) return Integer;
   
   -- Function to subtract two numbers
   function Subtract (A, B : Integer) return Integer;
   
   -- Function to multiply two numbers
   function Multiply (A, B : Integer) return Integer;
   
   -- Function to divide two numbers
   function Divide (A, B : Integer) return Float;
   
   -- Function to calculate power of a number
   function Power (Base : Integer; Exponent : Integer) return Integer;
   
   -- Function to calculate factorial
   function Factorial (N : Integer) return Integer;
end Math_Pkg;