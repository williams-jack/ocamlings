(* [match] tries its cases from top to bottom and uses the first one that fits:

     match n with
     | 0 -> "none"
     | 1 | 2 | 3 -> "a few"
     | _ -> "many"

   [|] between patterns means "or", and [_] fits everything. The compiler warns
   you about cases that are missing and cases that can never be reached. *)

(* TODO: 0 is "zero", 1 and 2 are "small", and anything else is "big".
   Do not use [if]. *)
let describe n =
  match n with
  | 0 -> "zero"
  | _ -> "big"
  | 1 -> "small"

(* TODO: Return the number of days in a month, where 1 is January. [leap] is true
   in a leap year, when February has 29 days instead of 28. A month that does not
   exist has 0 days. Use [match] for the month, with as few cases as you can. *)
let days_in_month month leap = failwith "TODO"

(* Tests *)
let () = assert (describe 0 = "zero")
let () = assert (describe 1 = "small")
let () = assert (describe 2 = "small")
let () = assert (describe 3 = "big")
let () = assert (days_in_month 1 false = 31)
let () = assert (days_in_month 8 false = 31)
let () = assert (days_in_month 9 false = 30)
let () = assert (days_in_month 2 false = 28)
let () = assert (days_in_month 2 true = 29)
let () = assert (days_in_month 12 true = 31)
let () = assert (days_in_month 0 false = 0 && days_in_month 13 false = 0)
