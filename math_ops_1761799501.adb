package Math_Ops is
   function Add(A, B : Integer) return Integer;
   function Subtract(A, B : Integer) return Integer;
   function Multiply(A, B : Integer) return Integer;
   function Divide(A, B : Integer) return Integer;
   function Power(Base : Integer; Exponent : Natural) return Integer;
   function Factorial(N : Natural) return Integer;
   function Modulo(A, B : Integer) return Integer;
   function Square_Root(N : Integer) return Float;
end Math_Ops;

package body Math_Ops is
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

   function Power(Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
      Temp_Base : Integer := Base;
      Temp_Exp : Natural := Exponent;
   begin
      while Temp_Exp > 0 loop
         if Temp_Exp mod 2 = 1 then
            Result := Result * Temp_Base;
         end if;
         Temp_Base := Temp_Base * Temp_Base;
         Temp_Exp := Temp_Exp / 2;
      end loop;
      return Result;
   end Power;

   function Factorial(N : Natural) return Integer is
      Result : Integer := 1;
   begin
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

   function Square_Root(N : Integer) return Float is
      X : Float := Float(N);
      Y : Float := 1.0;
      Tolerance : constant Float := 0.00001;
   begin
      if N < 0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      while abs(X - Y) > Tolerance loop
         X := (X + Y) / 2.0;
         Y := Float(N) / X;
      end loop;
      return X;
   end Square_Root;

end Math_Ops;
