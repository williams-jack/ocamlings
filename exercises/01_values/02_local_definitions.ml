(* [let name = value in expression] defines a name for one expression only. You
   can use several, one after the other:

     let cylinder_volume radius height =
       let base = 3 * radius * radius in
       base * height

   [cylinder_volume] is a function with two parameters. The last expression is its
   result: OCaml has no "return". *)

(* TODO: Make this compile by adding one keyword. *)
let seconds_in hours =
  let minutes = hours * 60
  minutes * 60

let x = 1
let result = let x = x + 1 in x * 10

(* TODO: Replace each 0 with the number you expect [x] and [result] to be. *)
let expected_x = 0
let expected_result = 0

(* TODO: A film lasts [length] seconds and has been playing for [played] seconds.
   Return the number of whole minutes that are left. Define two local names on the
   way: one for the seconds that are left, and one for the minutes. A film that
   has played for longer than its length has 0 minutes left.

   [a / b] drops the remainder: 119 / 60 is 1. [max a b] is the larger of two
   numbers. *)
let minutes_left length played = failwith "TODO"

(* Tests *)
let () = assert (seconds_in 2 = 7200)
let () = assert (x = expected_x)
let () = assert (result = expected_result)
let () = assert (minutes_left 3600 0 = 60)
let () = assert (minutes_left 3600 3540 = 1)
let () = assert (minutes_left 3600 3541 = 0)
let () = assert (minutes_left 3600 9999 = 0)
