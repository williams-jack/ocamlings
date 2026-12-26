let describe_temperature degrees =
  match degrees with
  | 0 -> "zero"
  | n when n < 0 -> "below zero"
  | _ -> "above zero"

(* Each case can rely on the ones above it: a score that reaches the "B" case is
   already known to be below 90. *)
let grade score =
  match score with
  | s when s < 0 || s > 100 -> "invalid"
  | s when s >= 90 -> "A"
  | s when s >= 75 -> "B"
  | s when s >= 50 -> "C"
  | _ -> "F"

let check_guess secret guess =
  match guess with
  | n when n = secret -> "correct"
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
