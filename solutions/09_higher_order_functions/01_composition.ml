let compose f g = fun x -> f (g x)

let double n = n * 2

let quadruple = compose double double
let rec repeat n f = if n = 0 then fun x -> x else compose (repeat (n - 1) f) f

(* The first function has to run first, so it is the second argument of
   compose. *)
let rec pipeline functions =
  match functions with
  | [] -> fun x -> x
  | f :: rest -> compose (pipeline rest) f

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
