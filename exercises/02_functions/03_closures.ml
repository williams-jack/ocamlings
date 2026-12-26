(* [fun x -> ...] is a function without a name. A function can return one, and the
   inner function still remembers the values around it:

     let make_greeter greeting = fun name -> greeting ^ ", " ^ name
     let welcome = make_greeter "Welcome"
     let line = welcome "Ada"                       is "Welcome, Ada"

   A function can also take another function as an argument, and call it. *)

(* TODO: Return a function that adds [n] to its argument. Use [fun]. *)
let make_adder n = n

(* TODO: Return a function that wraps its argument in a tag: with the name "b",
   the text "hi" becomes "<b>hi</b>". Build the opening and closing tags only
   once, before the [fun]. *)
let make_tagger name = failwith "TODO"

(* TODO: Return a function that calls [f] twice: first on its argument, then on
   the result of that. *)
let twice f = failwith "TODO"

(* Tests *)
let add_two = make_adder 2
let add_ten = make_adder 10

(* Each function remembers its own [n]. *)
let () = assert (add_two 5 = 7)
let () = assert (add_ten 5 = 15)

let bold = make_tagger "b"
let () = assert (bold "hi" = "<b>hi</b>")
let () = assert (bold "" = "<b></b>")
let () = assert (make_tagger "i" (bold "hi") = "<i><b>hi</b></i>")

let add_four = twice add_two
let () = assert (add_four 5 = 9)
let () = assert (twice String.trim " hi " = "hi")
let () = assert (twice bold "hi" = "<b><b>hi</b></b>")
