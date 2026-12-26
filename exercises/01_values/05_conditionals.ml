(* [if] is an expression: it has a value, so both branches need the same type.

     let sign n = if n < 0 then "minus" else if n = 0 then "zero" else "plus"

   Combine conditions with [&&] (and), [||] (or) and [not]. Use [=] to ask whether
   two values are equal and [<>] whether they differ. [==] and [!=] exist too, but
   they compare places in memory, which is almost never what you want. *)

(* TODO: Return "child" below 13, "teen" from 13 to 19, and "adult" above 19. *)
let age_group age = if age < 13 then "child"

(* TODO: Compare the contents of the strings. Change only the operator. *)
let same_word a b = a == b

(* TODO: Return [n], but never less than [low] or more than [high]. *)
let clamp low high n = failwith "TODO"

(* TODO: A year is a leap year if it is divisible by 4, except that years
   divisible by 100 are not, unless they are divisible by 400 too. Write it as a
   single condition, without [if]. *)
let is_leap_year year = failwith "TODO"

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
