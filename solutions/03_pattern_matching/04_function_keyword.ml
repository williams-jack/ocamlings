let is_vowel = function
  | 'a' | 'e' | 'i' | 'o' | 'u' -> true
  | _ -> false

let is_digit = function
  | '0' .. '9' -> true
  | _ -> false

(* The vowels come first, so the ranges below only see the other letters. *)
let classify = function
  | 'a' | 'e' | 'i' | 'o' | 'u' | 'A' | 'E' | 'I' | 'O' | 'U' -> "vowel"
  | 'a' .. 'z' | 'A' .. 'Z' -> "consonant"
  | '0' .. '9' -> "digit"
  | _ -> "other"

let shift by =
  let move first c =
    Char.chr (Char.code first + ((Char.code c - Char.code first + by) mod 26))
  in
  function
  | 'a' .. 'z' as c -> move 'a' c
  | 'A' .. 'Z' as c -> move 'A' c
  | c -> c

let encrypt by text = String.map (shift by) text

(* Tests *)
let () = assert (is_vowel 'e' && not (is_vowel 'x'))
let () = assert (is_digit '0' && is_digit '7' && not (is_digit 'x'))
let () = assert (classify 'e' = "vowel" && classify 'E' = "vowel")
let () = assert (classify 'x' = "consonant" && classify 'X' = "consonant")
let () = assert (classify '7' = "digit")
let () = assert (classify ' ' = "other")
let () = assert (shift 3 'a' = 'd')
let () = assert (shift 3 'y' = 'b')
let () = assert (shift 3 'Y' = 'B')
let () = assert (shift 26 'q' = 'q')
let () = assert (shift 3 '!' = '!')
let () = assert (encrypt 3 "Hello, Zoe!" = "Khoor, Crh!")
let () = assert (encrypt 23 (encrypt 3 "Hello, Zoe!") = "Hello, Zoe!")
