(* Work that is left to do after a recursive call has to be remembered, and that
   takes space on the stack. If the call is the very last thing that happens,
   nothing has to be remembered. That is a tail call. To get one, pass the answer
   so far to the next call:

     let stars n =
       let rec loop line n = if n = 0 then line else loop (line ^ "*") (n - 1) in
       loop "" n

   [n * f (n - 1)] is not a tail call, because the multiplication comes after
   it. *)

(* This makes the stack small, so that a long recursion without tail calls fails
   with "Stack overflow". *)
let () = Gc.set { (Gc.get ()) with stack_limit = 100_000 }

(* TODO: Add the numbers from 1 to [n]. Finish [loop] with a single call to
   itself, and nothing left to do after that call. *)
let sum_to n =
  let rec loop total n =
    if n = 0 then total else failwith "TODO"
  in
  loop 0 n

(* TODO: Multiply the numbers from 1 to [n], with a tail call. Write the local
   function yourself. *)
let factorial n = failwith "TODO"

(* TODO: Start with [n]. Halve it if it is even, and otherwise multiply it by 3
   and add 1. Count the steps until it reaches 1: from 6 you get 3, 10, 5, 16, 8,
   4, 2 and 1, which is 8 steps. Use a tail call. *)
let collatz_steps n = failwith "TODO"

(* TODO: Return the smallest number from 2 up that divides [n], which is at least
   2. For a prime number that is the number itself. Use a tail call. *)
let smallest_divisor n = failwith "TODO"

(* Tests *)
let () = assert (sum_to 0 = 0)
let () = assert (sum_to 4 = 10)
let () = assert (sum_to 1_000_000 = 500_000_500_000)
let () = assert (factorial 0 = 1)
let () = assert (factorial 5 = 120)
(* The result is far too large for an int, but the calls still have to finish. *)
let () = ignore (factorial 1_000_000)
let () = assert (collatz_steps 1 = 0)
let () = assert (collatz_steps 6 = 8)
let () = assert (collatz_steps 27 = 111)
let () = assert (smallest_divisor 2 = 2)
let () = assert (smallest_divisor 91 = 7)
let () = assert (smallest_divisor 1_000_003 = 1_000_003)
