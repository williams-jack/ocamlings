let age_group age =
  if age < 13 then "child" else if age <= 19 then "teen" else "adult"

let same_word a b = a = b
let clamp low high n = if n < low then low else if n > high then high else n

(* The result of a condition is already a bool: there is no need to write
   "if ... then true else false". *)
let is_leap_year year =
  year mod 4 = 0 && (year mod 100 <> 0 || year mod 400 = 0)

(* Tests *)
let () = assert (age_group 12 = "child")
let () = assert (age_group 13 = "teen")
let () = assert (age_group 19 = "teen")
let () = assert (age_group 20 = "adult")
let () = assert (same_word "camel" ("cam" ^ "el"))
let () = assert (clamp 0 10 5 = 5)
let () = assert (clamp 0 10 (-3) = 0)
let () = assert (clamp 0 10 11 = 10)
let () = assert (clamp 0 10 10 = 10)
let () = assert (is_leap_year 2024)
let () = assert (not (is_leap_year 2023))
let () = assert (not (is_leap_year 1900))
let () = assert (is_leap_year 2000)
