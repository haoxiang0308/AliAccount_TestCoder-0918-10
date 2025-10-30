-module(power).
-export([pow/2]).

% Base case: any number to the power of 0 is 1
pow(_, 0) -> 1;
% For positive exponents, multiply base by power of (exponent-1)
pow(Base, Exp) when Exp > 0 ->
    Base * pow(Base, Exp - 1);
% For negative exponents, calculate positive power and take reciprocal
pow(Base, Exp) when Exp < 0 ->
    1 / pow(Base, -Exp).