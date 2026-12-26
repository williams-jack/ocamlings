(* [^] joins two strings. A string in double quotes and a char in single quotes
   are different types: "A" is a string and 'A' is a char.

     String.length "camel"             is 5
     "camel".[0]                       is 'c', because counting starts at 0
     String.make 3 '-'                 is "---"
     String.uppercase_ascii "camel"    is "CAMEL"
     String.sub "camel" 1 3            is "ame": 3 characters, from position 1 *)

let name = "Ada"
let age = 36

(* TODO: Build "Ada is 36" from [name] and [age]. [string_of_int] converts an
   int. *)
let sentence = name + " is " + age

(* TODO: Get the first character of [name]. *)
let initial = name.(0)

(* TODO: Return the last character of a text that is not empty. *)
let last_char text = failwith "TODO"

(* TODO: "Ada" and "Lovelace" should become "A.L.". *)
let initials first last = failwith "TODO"

(* TODO: Make the first letter uppercase and the rest lowercase: "oCAML" becomes
   "Ocaml". The text is not empty. Do not use String.capitalize_ascii. *)
let capitalize text = failwith "TODO"

(* Tests *)
let () = assert (sentence = "Ada is 36")
let () = assert (initial = 'A')
let () = assert (last_char "camel" = 'l')
let () = assert (last_char "x" = 'x')
let () = assert (initials "Ada" "Lovelace" = "A.L.")
let () = assert (initials "A" "L" = "A.L.")
let () = assert (capitalize "oCAML" = "Ocaml")
let () = assert (capitalize "x" = "X")
