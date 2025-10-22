(* OCaml模块封装数学函数 *)
module Math = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else ~-.x

  (* 计算两数的最大值 *)
  let max x y = if x >= y then x else y

  (* 计算两数的最小值 *)
  let min x y = if x <= y then x else y

  (* 计算幂次方 *)
  let power base exp = base ** exp

  (* 计算阶乘 *)
  let factorial n =
    let rec aux acc i =
      if i <= 1 then acc
      else aux (acc * i) (i - 1)
    in
    aux 1 n

  (* 计算圆的面积 *)
  let circle_area radius = 3.141592653589793 *. (radius *. radius)

  (* 计算圆的周长 *)
  let circle_circumference radius = 2.0 *. 3.141592653589793 *. radius

  (* 求两点间距离 *)
  let distance x1 y1 x2 y2 = 
    sqrt (((x2 -. x1) *. (x2 -. x1)) +. ((y2 -. y1) *. (y2 -. y1)))
end