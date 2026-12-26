let greet ?(greeting = "Hello") name = greeting ^ ", " ^ name ^ "!"

let pad ?(fill = ' ') ~width text =
  let missing = max 0 (width - String.length text) in
  String.make missing fill ^ text

let mask ?(hidden = '*') digits =
  let width = String.length digits in
  String.sub digits (width - 4) 4 |> pad ~fill:hidden ~width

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
