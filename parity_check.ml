(* Функция для проверки четности числа *)
let is_even n = n mod 2 = 0;;

(* Пример использования *)
print_endline (if is_even 4 then "4 - четное" else "4 - нечетное");;
print_endline (if is_even 5 then "5 - четное" else "5 - нечетное");;