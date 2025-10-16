--  math_ops.ads: Ada package specification for mathematical operations
package Math_Ops is

   -- Function to add two integers
   function Add(A, B : Integer) return Integer;

   -- Function to subtract two integers
   function Subtract(A, B : Integer) return Integer;

   -- Function to multiply two integers
   function Multiply(A, B : Integer) return Integer;

   -- Function to divide two integers (returns quotient)
   function Divide(A, B : Integer) return Integer;

   -- Function to calculate power (A raised to the power of B)
   function Power(A : Integer; B : Natural) return Integer;

   -- Function to calculate the absolute value
   function Absolute_Value(X : Integer) return Integer;

   -- Function to find the maximum of two integers
   function Max(A, B : Integer) return Integer;

   -- Function to find the minimum of two integers
   function Min(A, B : Integer) return Integer;

end Math_Ops;