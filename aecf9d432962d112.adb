-- Пакет для математических операций
package Math_Operations is
   -- Функция для сложения двух чисел
   function Add(A, B : Integer) return Integer;
   
   -- Функция для вычитания двух чисел
   function Subtract(A, B : Integer) return Integer;
   
   -- Функция для умножения двух чисел
   function Multiply(A, B : Integer) return Integer;
   
   -- Функция для деления двух чисел
   function Divide(A, B : Integer) return Float;
   
   -- Функция для возведения в степень
   function Power(Base, Exponent : Integer) return Integer;
end Math_Operations;

-- Тело пакета
package body Math_Operations is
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
   
   function Power(Base, Exponent : Integer) return Integer is
      Result : Integer := 1;
      I : Integer;
   begin
      for I in 1..Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;
end Math_Operations;