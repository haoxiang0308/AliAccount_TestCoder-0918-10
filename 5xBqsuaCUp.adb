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

   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;

   function Power(Base, Exponent : Integer) return Integer is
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

   function Factorial(N : Integer) return Integer is
      Result : Integer := 1;
      I : Integer;
   begin
      if N < 0 then
         raise Constraint_Error with "Negative factorial not supported";
      end if;
      
      for I in 1..N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;

   function Modulo(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Modulo by zero";
      end if;
      return A mod B;
   end Modulo;

   function Square_Root(N : Integer) return Integer is
      Result : Integer := N;
      Temp : Integer;
   begin
      if N < 0 then
         raise Constraint_Error with "Negative square root not supported";
      end if;
      
      if N = 0 or N = 1 then
         return N;
      end if;
      
      loop
         Temp := Result;
         Result := (Result + N/Result) / 2;
         exit when Result >= Temp;
      end loop;
      
      -- Check if the result is accurate
      if Result * Result > N then
         Result := Result - 1;
      end if;
      
      return Result;
   end Square_Root;
end Math_Operations;