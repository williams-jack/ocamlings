let name = "Ada"
let age = 36

let sentence = name ^ " is " ^ string_of_int age
let initial = name.[0]
let last_char text = text.[String.length text - 1]

(* ^ only joins strings, so each char has to become a string first. *)
let initials first last =
  String.make 1 first.[0] ^ "." ^ String.make 1 last.[0] ^ "."

let capitalize text =
  let first = String.sub text 0 1 in
  let rest = String.sub text 1 (String.length text - 1) in
  String.uppercase_ascii first ^ String.lowercase_ascii rest

(* Tests *)
let () = assert (sentence = "Ada is 36")
let () = assert (initial = 'A')
let () = assert (last_char "camel" = 'l')
let () = assert (last_char "x" = 'x')
let () = assert (initials "Ada" "Lovelace" = "A.L.")
let () = assert (initials "A" "L" = "A.L.")
let () = assert (capitalize "oCAML" = "Ocaml")
let () = assert (capitalize "x" = "X")
