(* A definition can only use names from above it. When two functions need each
   other, join them with [and]. There is one [let rec] for the whole group:

     let rec ping n = if n = 0 then "ping" else pong (n - 1)
     and pong n = if n = 0 then "pong" else ping (n - 1) *)

(* TODO: Make this compile. Change only the start of the second definition. *)
let rec is_even n = if n = 0 then true else is_odd (n - 1)

let rec is_odd n = if n = 0 then false else is_even (n - 1)

(* TODO: Two sequences of numbers are defined with the help of each other:

     female 0 = 1    female n = n - male (female (n - 1))
     male 0 = 0      male n = n - female (male (n - 1))

   Write both functions. *)
let female n = failwith "TODO"
let male n = failwith "TODO"

(* TODO: A code is valid if it alternates between lowercase letters and digits,
   starts with a letter and ends with a digit, like "a1" or "x7y0". An empty code
   is valid. Write [letter_at], which checks a text from position [i] on when a
   letter should come next, and [digit_at], which does the same for a digit. *)
let letter_at text i = failwith "TODO"
let digit_at text i = failwith "TODO"

let is_valid_code text = letter_at text 0

(* Tests *)
let () = assert (is_even 10 && not (is_even 7))
let () = assert (is_odd 7 && not (is_odd 10))
let () = assert (female 0 = 1 && male 0 = 0)
let () = assert (female 1 = 1 && male 1 = 0)
let () = assert (female 7 = 5 && male 7 = 4)
let () = assert (female 10 = 6 && male 10 = 6)
let () = assert (is_valid_code "")
let () = assert (is_valid_code "a1")
let () = assert (is_valid_code "x7y0")
let () = assert (not (is_valid_code "a"))
let () = assert (not (is_valid_code "1a"))
let () = assert (not (is_valid_code "a1b"))
let () = assert (not (is_valid_code "a12"))
let () = assert (not (is_valid_code "ab1"))
