(* OCaml数学函数模块 *)
module Math = struct
  (* 基本算术运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y
  
  (* 幂运算 *)
  let power base exponent = base ** exponent
  
  (* 开方运算 *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else sqrt x
  
  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x
  
  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y
  
  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  
  (* 对数函数 *)
  let log x = 
    if x <= 0.0 then failwith "Logarithm of non-positive number"
    else log x
  
  let log10 x = 
    if x <= 0.0 then failwith "Log10 of non-positive number"
    else log10 x
  
  (* 圆周率 *)
  let pi = 3.14159265358979323846
  
  (* e常数 *)
  let e = 2.71828182845904523536
  
  (* 阶乘函数 *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n
end

(* 使用示例 *)
let () =
  print_endline "Math module examples:";
  Printf.printf "2 + 3 = %f\n" (Math.add 2.0 3.0);
  Printf.printf "5 - 2 = %f\n" (Math.subtract 5.0 2.0);
  Printf.printf "4 * 3 = %f\n" (Math.multiply 4.0 3.0);
  Printf.printf "10 / 2 = %f\n" (Math.divide 10.0 2.0);
  Printf.printf "2^3 = %f\n" (Math.power 2.0 3.0);
  Printf.printf "sqrt(16) = %f\n" (Math.sqrt 16.0);
  Printf.printf "sin(pi/2) = %f\n" (Math.sin (Math.pi /. 2.0));
  Printf.printf "log(e) = %f\n" (Math.log Math.e);
  Printf.printf "5! = %d\n" (Math.factorial 5)