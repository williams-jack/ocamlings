(* A question mark makes a parameter optional, and you can give it a default:

     let price ?(tax = 20) amount = amount + amount * tax / 100

     price 200               is 240
     price ~tax:10 200       is 220

   Put an ordinary parameter after the optional ones. When that one arrives, OCaml
   knows that no more optional arguments are coming. *)

(* TODO: Make [greeting] optional, with "Hello" as the default. *)
let greet ~greeting name = greeting ^ ", " ^ name ^ "!"

(* TODO: Fill up a text with spaces on the left until it is [width] characters
   long. Leave a text alone if it is already that long or longer. Add an optional
   parameter [fill] for the character to use, which is a space by default. *)
let pad ~width text = failwith "TODO"

(* TODO: Write a bank card number with only its last 4 digits visible. Hide the
   others with one [hidden] character each, which is '*' by default. Use [pad].
   The number has at least 4 digits. *)
let mask digits = failwith "TODO"

(* Tests *)
let () = assert (greet "Ada" = "Hello, Ada!")
let () = assert (greet ~greeting:"Hi" "Ada" = "Hi, Ada!")
let () = assert (pad ~width:5 "42" = "   42")
let () = assert (pad ~fill:'0' ~width:5 "42" = "00042")
let () = assert (pad ~width:2 "42" = "42")
let () = assert (pad ~width:1 "42" = "42")
let () = assert (mask "1234567890" = "******7890")
let () = assert (mask ~hidden:'#' "12345" = "#2345")
let () = assert (mask "1234" = "1234")
