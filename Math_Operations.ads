-- Ada package specification for mathematical operations
package Math_Operations is

   function Add(A, B : Float) return Float;
   function Subtract(A, B : Float) return Float;
   function Multiply(A, B : Float) return Float;
   function Divide(A, B : Float) return Float;
   function Power(Base, Exponent : Float) return Float;
   function Square_Root(Value : Float) return Float;

end Math_Operations;