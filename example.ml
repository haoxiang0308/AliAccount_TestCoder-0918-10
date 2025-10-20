(* 示例程序，演示如何使用Math模块 *)
open Math_functions_de61ab3a

let () =
  (* 测试平方函数 *)
  Printf.printf "5的平方是: %f\n" (Math.square 5.0);
  
  (* 测试立方函数 *)
  Printf.printf "3的立方是: %f\n" (Math.cube 3.0);
  
  (* 测试绝对值函数 *)
  Printf.printf "-7的绝对值是: %f\n" (Math.abs (-7.0));
  
  (* 测试最大值函数 *)
  Printf.printf "10和15的最大值是: %f\n" (Math.max 10.0 15.0);
  
  (* 测试最小值函数 *)
  Printf.printf "8和12的最小值是: %f\n" (Math.min 8.0 12.0);
  
  (* 测试幂运算 *)
  Printf.printf "2的8次方是: %f\n" (Math.power 2.0 8.0);
  
  (* 测试阶乘 *)
  Printf.printf "5的阶乘是: %d\n" (Math.factorial 5);
  
  (* 测试两点间距离 *)
  Printf.printf "点(0,0)和点(3,4)之间的距离是: %f\n" (Math.distance 0.0 0.0 3.0 4.0);
  
  (* 测试质数判断 *)
  Printf.printf "17是质数吗? %b\n" (Math.is_prime 17);
  Printf.printf "18是质数吗? %b\n" (Math.is_prime 18);
  
  (* 测试圆的面积和周长 *)
  Printf.printf "半径为5的圆的面积是: %f\n" (Math.circle_area 5.0);
  Printf.printf "半径为5的圆的周长是: %f\n" (Math.circle_circumference 5.0)