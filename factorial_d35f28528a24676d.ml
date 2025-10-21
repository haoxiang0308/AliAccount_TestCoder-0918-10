let rec factorial n =
  if n <= 1 then
    1
  else
    n * factorial (n - 1)

let () =
  print_endline ("Factorial of 5 is: " ^ string_of_int (factorial 5));
  print_endline ("Factorial of 0 is: " ^ string_of_int (factorial 0));
  print_endline ("Factorial of 7 is: " ^ string_of_int (factorial 7))
