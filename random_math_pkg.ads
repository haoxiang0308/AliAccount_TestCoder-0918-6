-- Спецификация пакета Ada для математических операций
package Random_Math_Pkg is
   function Add(A, B : Integer) return Integer;
   function Subtract(A, B : Integer) return Integer;
   function Multiply(A, B : Integer) return Integer;
   function Divide(A, B : Integer) return Integer;
   function Power(Base, Exponent : Integer) return Integer;
end Random_Math_Pkg;