(* A result is like an option that can explain itself:

     type ('a, 'e) result = Ok of 'a | Error of 'e

   The error can be a string, but a variant is often better. Other code can match
   on it, and the text for people is written in one place only. *)

type age_error =
  | Not_a_number of string
  | Negative of int
  | Too_old of int

(* TODO: Return Ok with the age, or the error that fits. The error carries the
   text or the number that was wrong. An age above 150 is too old. Do not use
   exceptions. *)
let parse_age text =
  match int_of_string_opt text with
  | Some age -> age
  | None -> Error "not a number"

(* TODO: Describe an error: "'old' is not a number", "-1 is negative" or
   "151 is too old". *)
let describe error = failwith "TODO"

(* TODO: Return "age 36" for a good age, and else the description of the error. *)
let show_age text = failwith "TODO"

(* TODO: Return Ok with all the ages, or the first error if there is one. *)
let rec parse_ages texts = failwith "TODO"

(* Tests *)
let () = assert (parse_age "36" = Ok 36)
let () = assert (parse_age "0" = Ok 0)
let () = assert (parse_age "150" = Ok 150)
let () = assert (parse_age "151" = Error (Too_old 151))
let () = assert (parse_age "-1" = Error (Negative (-1)))
let () = assert (parse_age "old" = Error (Not_a_number "old"))
let () = assert (describe (Not_a_number "old") = "'old' is not a number")
let () = assert (show_age "36" = "age 36")
let () = assert (show_age "-1" = "-1 is negative")
let () = assert (show_age "151" = "151 is too old")
let () = assert (parse_ages [ "1"; "2" ] = Ok [ 1; 2 ])
let () = assert (parse_ages [] = Ok [])
let () = assert (parse_ages [ "1"; "x"; "-1" ] = Error (Not_a_number "x"))
