(* OCaml module for mathematical functions *)
module Math = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y
  
  (* Power and root functions *)
  let power base exponent = base ** exponent
  let square_root x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x
  let cube_root x = 
    if x < 0.0 then 
      ~-. (abs_float x ** (1.0 /. 3.0))
    else 
      x ** (1.0 /. 3.0)
  
  (* Trigonometric functions *)
  let sine x = sin x
  let cosine x = cos x
  let tangent x = tan x
  let arcsine x = 
    if x < -1.0 || x > 1.0 then
      failwith "Arcsine input must be between -1 and 1"
    else
      asin x
  let arccosine x = 
    if x < -1.0 || x > 1.0 then
      failwith "Arccosine input must be between -1 and 1"
    else
      acos x
  let arctangent x = atan x
  
  (* Logarithmic functions *)
  let natural_log x = 
    if x <= 0.0 then
      failwith "Logarithm input must be positive"
    else
      log x
  let log_base base x = 
    if x <= 0.0 || base <= 0.0 || base = 1.0 then
      failwith "Invalid input for logarithm"
    else
      log x /. log base
  let log10 x = 
    if x <= 0.0 then
      failwith "Logarithm base 10 input must be positive"
    else
      log10 x
  
  (* Constants *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536
  
  (* Other useful functions *)
  let absolute x = abs_float x
  let factorial n = 
    if n < 0 then 
      failwith "Factorial input must be non-negative"
    else
      let rec fact acc i = 
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in fact 1 n
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y
end