(* [function] is short for a function that matches on its last argument right
   away. These two are the same:

     let is_zero n = match n with 0 -> true | _ -> false
     let is_zero = function 0 -> true | _ -> false

   A range of characters is a pattern as well: ['a' .. 'f']. Put [as] after a
   pattern to name what it matched: [| ('a' .. 'f' as c) -> ...]. *)

(* TODO: Make this compile by changing one keyword. *)
let is_vowel = fun
  | 'a' | 'e' | 'i' | 'o' | 'u' -> true
  | _ -> false

(* TODO: Accept every digit. Change only the first pattern, to a range. *)
let is_digit = function
  | '0' -> true
  | _ -> false

(* TODO: Return "vowel", "consonant", "digit" or "other". Uppercase letters count
   too. Use [function]. *)
let classify = fun _ -> failwith "TODO"

(* TODO: Move a letter [by] places along the alphabet, going back to the start
   after the last letter: 'y' moved by 3 is 'b'. Uppercase stays uppercase, and
   all other characters stay the same. [by] is 0 or more.

   [Char.code] gives the number of a character, and [Char.chr] goes back. The
   letters have consecutive numbers, so [Char.code c - Char.code 'a'] is 0 for 'a'
   and 25 for 'z'. *)
let shift by = fun _ -> failwith "TODO"

(* TODO: Encrypt a text by shifting every character. Use [shift] and
   String.map. *)
let encrypt by text = failwith "TODO"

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
