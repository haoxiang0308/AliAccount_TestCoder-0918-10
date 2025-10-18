-- Пакет для математических операций
package Math_Ops is
   -- Функция для сложения двух чисел
   function Add(A, B : in Integer) return Integer;
   
   -- Функция для вычитания двух чисел
   function Subtract(A, B : in Integer) return Integer;
   
   -- Функция для умножения двух чисел
   function Multiply(A, B : in Integer) return Integer;
   
   -- Функция для деления двух чисел
   function Divide(A, B : in Integer) return Integer;
   
   -- Функция для возведения в степень
   function Power(Base, Exponent : in Integer) return Integer;
   
   -- Функция для вычисления факториала
   function Factorial(N : in Integer) return Integer;
end Math_Ops;

-- Тело пакета
package body Math_Ops is
   function Add(A, B : in Integer) return Integer is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : in Integer) return Integer is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : in Integer) return Integer is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : in Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : in Integer) return Integer is
      Result : Integer := 1;
      I : Integer;
   begin
      if Exponent < 0 then
         raise Constraint_Error with "Negative exponent not supported";
      end if;
      
      for I in 1..Exponent loop
         Result := Result * Base;
      end loop;
      
      return Result;
   end Power;
   
   function Factorial(N : in Integer) return Integer is
      Result : Integer := 1;
      I : Integer;
   begin
      if N < 0 then
         raise Constraint_Error with "Factorial of negative number not defined";
      end if;
      
      for I in 1..N loop
         Result := Result * I;
      end loop;
      
      return Result;
   end Factorial;
end Math_Ops;