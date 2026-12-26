(* A tuple groups a fixed number of values, which can have different types. Take
   one apart with a pattern, in a parameter, after [let] or in a [match]:

     let person = ("Ada", 36)                 has the type string * int
     let name, age = person
     let describe (name, age) = name ^ " " ^ string_of_int age

   A tuple is a good way to return two results. *)

(* TODO: Swap the two halves. *)
let swap (a, b) = (a, b)

(* TODO: Return the smaller number first. Change only one branch. *)
let min_max x y = if x < y then (x, y) else (x, y)

(* TODO: Return the quotient and the remainder of [a / b] as a pair. *)
let divide a b = failwith "TODO"

(* TODO: Return the smallest and the largest number of a list as a pair. [first]
   is the first number and [rest] holds the others. Use recursion, and go through
   the list only once. *)
let bounds first rest = failwith "TODO"

(* TODO: Turn a list of pairs into a pair of lists. *)
let rec unzip pairs = failwith "TODO"

(* Tests *)
let () = assert (swap (1, "one") = ("one", 1))
let () = assert (min_max 4 9 = (4, 9))

(* A definition can take a tuple apart. *)
let low, high = min_max 9 4
let () = assert (low = 4 && high = 9)
let () = assert (divide 17 5 = (3, 2))
let () = assert (divide 3 5 = (0, 3))
let () = assert (bounds 5 [ 3; 9; 4 ] = (3, 9))
let () = assert (bounds 5 [] = (5, 5))
let () = assert (bounds (-1) [ -7 ] = (-7, -1))
let () =
  assert (
    unzip [ (1, "a"); (2, "b"); (3, "c") ]
    = ([ 1; 2; 3 ], [ "a"; "b"; "c" ]))
let () = assert (unzip [] = ([], []))
