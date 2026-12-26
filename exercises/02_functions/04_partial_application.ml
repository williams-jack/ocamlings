(* Give a function fewer arguments than it takes, and you get a function that
   waits for the rest:

     let area width height = width * height
     let strip = area 10             a function that waits for the height
     let small = strip 3             is 30

   An operator in parentheses is a function too: [( + ) 1 2] is 3. Write spaces
   inside the parentheses, because an opening parenthesis and a star start a
   comment. *)

let scale factor n = factor * n
let surround before after text = before ^ text ^ after

(* TODO: Define [triple] by giving [scale] only one argument. Do not add a
   parameter. *)
let triple = scale

(* TODO: [decrement n] should be n - 1. Keep it a partially applied operator. *)
let decrement = ( - ) 1

(* TODO: Define these two with [surround], without adding a parameter.
   [quote "hi"] is "'hi'" and [question "Why"] is "Why?". *)
let quote text = failwith "TODO"
let question text = failwith "TODO"

(* TODO: Return half of [n]. Partial application fills in the first argument, but
   here you know the second one. Use [fun] and [/]. *)
let half = ( / ) 2

(* Tests *)
let () = assert (triple 5 = 15)
let () = assert (decrement 5 = 4)
let () = assert (quote "hi" = "'hi'")
let () = assert (question "Why" = "Why?")
let () = assert (half 10 = 5)
let () = assert (half 0 = 0)
