-- Ada package specification for mathematical operations
package Math_Operations is

   -- Function to add two numbers
   function Add(A, B : Float) return Float;
   
   -- Function to subtract two numbers
   function Subtract(A, B : Float) return Float;
   
   -- Function to multiply two numbers
   function Multiply(A, B : Float) return Float;
   
   -- Function to divide two numbers
   function Divide(A, B : Float) return Float;
   
   -- Function to calculate power of a number
   function Power(Base, Exponent : Float) return Float;
   
   -- Function to calculate square root of a number
   function Square_Root(Value : Float) return Float;

   -- Exception declarations
   Division_By_Zero : exception;
   Invalid_Input    : exception;

end Math_Operations;