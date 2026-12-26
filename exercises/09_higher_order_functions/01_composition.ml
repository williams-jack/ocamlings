(* Functions are values: you can pass them to other functions, return them and
   keep them in lists. A function that works with other functions is called
   higher-order. You have already met [twice], [flip] and String.map. *)

(* TODO: Apply [g] first, then [f]. *)
let compose f g = fun x -> g (f x)

let double n = n * 2

(* TODO: Multiply by 4. Use only [compose] and [double]. *)
let quadruple = double

(* TODO: Return a function that applies [f] to its argument [n] times. If [n] is
   0, that function returns its argument unchanged. *)
let rec repeat n f = failwith "TODO"

(* TODO: Turn a list of functions into one function that applies them all,
   starting with the first one in the list. An empty list gives a function that
   changes nothing. *)
let rec pipeline functions = failwith "TODO"

(* Tests *)
let count_digits = compose String.length string_of_int
let () = assert (count_digits 1234 = 4)
let () = assert (quadruple 5 = 20)
let () = assert (repeat 0 double 5 = 5)
let () = assert (repeat 10 double 1 = 1024)
let () = assert (repeat 3 (fun text -> text ^ "!") "hi" = "hi!!!")
let () = assert (pipeline [] 5 = 5)
let () = assert (pipeline [ double; (fun n -> n + 1) ] 5 = 11)
let () = assert (pipeline [ (fun n -> n + 1); double ] 5 = 12)
let clean =
  pipeline [ String.trim; String.lowercase_ascii; String.capitalize_ascii ]
let () = assert (clean "  oCAML " = "Ocaml")
