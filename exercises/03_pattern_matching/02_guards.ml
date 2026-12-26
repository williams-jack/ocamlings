(* A name in a pattern fits everything, and stands for the value in that case. A
   guard, written with [when], adds a condition:

     match n with
     | 0 -> "zero"
     | n when n mod 2 = 0 -> "even"
     | _ -> "odd"

   A pattern can't compare with a variable. [| limit -> ...] does not mean "equal
   to limit": it makes a new name called limit, which fits everything. *)

(* TODO: Return "below zero" for negative numbers. Add one case, with a guard. *)
let describe_temperature degrees =
  match degrees with
  | 0 -> "zero"
  | _ -> "above zero"

(* TODO: 90 and up is "A", 75 and up is "B", 50 and up is "C", and the rest is
   "F". A score below 0 or above 100 is "invalid". Use guards. *)
let grade score = failwith "TODO"

(* TODO: This should compare the guess with the secret number, but it always says
   "correct". Fix the first pattern. *)
let check_guess secret guess =
  match guess with
  | secret -> "correct"
  | n when n < secret -> "too low"
  | _ -> "too high"

(* Tests *)
let () = assert (describe_temperature (-5) = "below zero")
let () = assert (describe_temperature 0 = "zero")
let () = assert (describe_temperature 5 = "above zero")
let () = assert (grade 100 = "A" && grade 90 = "A")
let () = assert (grade 89 = "B" && grade 75 = "B")
let () = assert (grade 74 = "C" && grade 50 = "C")
let () = assert (grade 49 = "F" && grade 0 = "F")
let () = assert (grade (-1) = "invalid" && grade 101 = "invalid")
let () = assert (check_guess 7 7 = "correct")
let () = assert (check_guess 7 3 = "too low")
let () = assert (check_guess 7 9 = "too high")
