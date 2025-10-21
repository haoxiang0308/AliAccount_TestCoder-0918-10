(* OCaml模块：封装数学函数 *)
module Math = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else ~-.x

  (* 计算两个数的最大值 *)
  let max x y = if x >= y then x else y

  (* 计算两个数的最小值 *)
  let min x y = if x <= y then x else y

  (* 计算幂 *)
  let power base exponent = base ** exponent

  (* 计算阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then invalid_arg "factorial: input must be non-negative"
    else fact 1 n

  (* 计算两点之间的距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt (((x2 -. x1) ** 2.) +. ((y2 -. y1) ** 2.))

  (* 判断一个数是否为质数 *)
  let is_prime n =
    if n <= 1 then false
    else if n = 2 then true
    else if n mod 2 = 0 then false
    else
      let limit = int_of_float (sqrt (float_of_int n)) in
      let rec check_divisor i =
        if i > limit then true
        else if n mod i = 0 then false
        else check_divisor (i + 2)
      in
      check_divisor 3
end

(* 使用示例 *)
let () =
  Printf.printf "Square of 5: %f\n" (Math.square 5.0);
  Printf.printf "Cube of 3: %f\n" (Math.cube 3.0);
  Printf.printf "Absolute value of -10: %f\n" (Math.abs (-10.0));
  Printf.printf "Max of 5 and 8: %d\n" (Math.max 5 8);
  Printf.printf "Min of 5 and 8: %d\n" (Math.min 5 8);
  Printf.printf "2^8: %f\n" (Math.power 2.0 8.0);
  Printf.printf "Factorial of 5: %d\n" (Math.factorial 5);
  Printf.printf "Distance between (0,0) and (3,4): %f\n" (Math.distance 0.0 0.0 3.0 4.0);
  Printf.printf "Is 17 prime? %b\n" (Math.is_prime 17)