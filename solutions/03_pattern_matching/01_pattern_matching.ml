let describe n =
  match n with
  | 0 -> "zero"
  | 1 | 2 -> "small"
  | _ -> "big"

let days_in_month month leap =
  match month with
  | 2 -> if leap then 29 else 28
  | 4 | 6 | 9 | 11 -> 30
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 -> 31
  | _ -> 0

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
