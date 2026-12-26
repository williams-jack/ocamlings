let add x y = x + y
let double x = add x x

let add_then_double x y = double (add x y)
let square x = x * x
let sum_of_squares a b = square a + square b
let is_between low high n = min low high <= n && n <= max low high

(* Tests *)
let () = assert (add 2 3 = 5)
let () = assert (add_then_double 2 3 = 10)
let () = assert (square (-4) = 16)
let () = assert (sum_of_squares 3 4 = 25)
let () = assert (is_between 1 10 5)
let () = assert (is_between 1 10 1 && is_between 1 10 10)
let () = assert (not (is_between 1 10 0) && not (is_between 1 10 11))
let () = assert (is_between 10 1 5)
