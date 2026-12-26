let rec power ~base ~exponent =
  if exponent = 0 then 1 else base * power ~base ~exponent:(exponent - 1)

let kilobyte = power ~exponent:10 ~base:2
let slice text ~start ~length = String.sub text start length

let replace_char ~from ~into text =
  String.map (fun c -> if c = from then into else c) text

(* Putting the text last is what makes this short form possible. *)
let spaces_to_dots = replace_char ~from:' ' ~into:'.'

(* Tests *)
let () = assert (kilobyte = 1024)
let () = assert (slice "ocaml" ~start:1 ~length:3 = "cam")
let () = assert (slice "ocaml" ~length:2 ~start:3 = "ml")
let () = assert (replace_char ~from:'l' ~into:'r' "lull" = "rurr")
let () = assert (replace_char ~into:'r' ~from:'l' "camel" = "camer")
let () = assert (replace_char ~from:'x' ~into:'y' "" = "")
let from = 'a' and into = 'o'
let () = assert (replace_char ~from ~into "camel" = "comel")
let () = assert (spaces_to_dots "a b c" = "a.b.c")
