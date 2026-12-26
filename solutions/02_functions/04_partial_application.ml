let scale factor n = factor * n
let surround before after text = before ^ text ^ after

let triple = scale 3

(* ( - ) 1 would be 1 - n, so add -1 instead. *)
let decrement = ( + ) (-1)

let quote = surround "'" "'"
let question = surround "" "?"
let half = fun n -> n / 2

(* Tests *)
let () = assert (triple 5 = 15)
let () = assert (decrement 5 = 4)
let () = assert (quote "hi" = "'hi'")
let () = assert (question "Why" = "Why?")
let () = assert (half 10 = 5)
let () = assert (half 0 = 0)
