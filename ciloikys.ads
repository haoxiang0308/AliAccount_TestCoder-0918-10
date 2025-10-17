-- Ada package specification for mathematical operations
package Ciloikys is

   -- Function to add two integers
   function Add(A, B : Integer) return Integer;
   
   -- Function to subtract two integers
   function Subtract(A, B : Integer) return Integer;
   
   -- Function to multiply two integers
   function Multiply(A, B : Integer) return Integer;
   
   -- Function to divide two integers (with division by zero check)
   function Divide(A, B : Integer) return Float;
   
   -- Function to calculate the power of a number
   function Power(Base : Integer; Exponent : Natural) return Integer;
   
   -- Function to calculate the square root of a number
   function Square_Root(Value : Float) return Float;
   
   -- Function to find the absolute value
   function Absolute_Value(Value : Integer) return Integer;

end Ciloikys;