(* Parameters and arguments are separated by spaces, without commas:

     let area width height = width * height
     let door = area 80 200

   A function call is worked out before any operator, so [area 2 3 + 1] means
   [(area 2 3) + 1]. Put parentheses around an argument that is a calculation or
   another call: [area (2 + 1) 3]. *)

(* TODO: Make [add] take two parameters. Remove one character. *)
let add x, y = x + y
let double x = add x x

(* TODO: Double the sum of [x] and [y]. Only add parentheses. *)
let add_then_double x y = double add x y

(* TODO: Write [square], then use it to write [sum_of_squares], which adds the
   squares of two numbers. *)
let square x = failwith "TODO"
let sum_of_squares a b = failwith "TODO"

(* TODO: Is [n] between [low] and [high]? Both limits count as between. The limits
   may come in either order, so use [min] and [max]. *)
let is_between low high n = failwith "TODO"

(* Tests *)
let () = assert (add 2 3 = 5)
let () = assert (add_then_double 2 3 = 10)
let () = assert (square (-4) = 16)
let () = assert (sum_of_squares 3 4 = 25)
let () = assert (is_between 1 10 5)
let () = assert (is_between 1 10 1 && is_between 1 10 10)
let () = assert (not (is_between 1 10 0) && not (is_between 1 10 11))
let () = assert (is_between 10 1 5)
