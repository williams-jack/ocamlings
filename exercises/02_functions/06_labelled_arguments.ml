(* A tilde gives a parameter a label. The caller writes the label too, and can
   then use any order:

     let area ~width ~height = width * height
     let door = area ~height:200 ~width:80

   If a variable has the same name as the label, [~width] is short for
   [~width:width]. *)

let rec power ~base ~exponent =
  if exponent = 0 then 1 else base * power ~base ~exponent:(exponent - 1)

(* TODO: Compute 2 to the power 10. Only add labels, and keep the order. *)
let kilobyte = power 10 2

(* TODO: Label two parameters, so that the calls in the tests compile. *)
let slice text start length = String.sub text start length

(* TODO: Replace every [from] character in the text with [into]. Label those two
   parameters, but not the text. Use String.map. *)
let replace_char from into text = failwith "TODO"

(* TODO: Define this with [replace_char]. Use labels, and do not add a
   parameter. *)
let spaces_to_dots text = failwith "TODO"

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
