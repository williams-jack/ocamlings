let make_adder n = fun x -> x + n

let make_tagger name =
  let opening = "<" ^ name ^ ">" and closing = "</" ^ name ^ ">" in
  fun text -> opening ^ text ^ closing

(* This means the same as [let twice f x = f (f x)]. *)
let twice f = fun x -> f (f x)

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
