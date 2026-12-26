(* This makes the stack small, so that a long recursion without tail calls fails
   with "Stack overflow". *)
let () = Gc.set { (Gc.get ()) with stack_limit = 100_000 }

let sum_to n =
  let rec loop total n =
    if n = 0 then total else loop (total + n) (n - 1)
  in
  loop 0 n

let factorial n =
  let rec loop product n =
    if n <= 1 then product else loop (product * n) (n - 1)
  in
  loop 1 n

let collatz_steps n =
  let rec loop steps n =
    if n = 1 then steps
    else if n mod 2 = 0 then loop (steps + 1) (n / 2)
    else loop (steps + 1) ((3 * n) + 1)
  in
  loop 0 n

(* The local function can use n from outside, so only the candidate is passed
   on. *)
let smallest_divisor n =
  let rec try_from candidate =
    if n mod candidate = 0 then candidate else try_from (candidate + 1)
  in
  try_from 2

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
