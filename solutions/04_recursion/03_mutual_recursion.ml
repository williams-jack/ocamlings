let rec is_even n = if n = 0 then true else is_odd (n - 1)
and is_odd n = if n = 0 then false else is_even (n - 1)

let rec female n = if n = 0 then 1 else n - male (female (n - 1))
and male n = if n = 0 then 0 else n - female (male (n - 1))

(* Each function stands for one state: "a letter comes next" and "a digit comes
   next". Many small parsers are written this way. *)
let rec letter_at text i =
  if i = String.length text then true
  else match text.[i] with 'a' .. 'z' -> digit_at text (i + 1) | _ -> false

and digit_at text i =
  if i = String.length text then false
  else match text.[i] with '0' .. '9' -> letter_at text (i + 1) | _ -> false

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
