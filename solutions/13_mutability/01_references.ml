let counter = ref 0

let increment () = counter := !counter + 1

(* Without the local name, the first assignment would lose the old content of
   a. *)
let swap a b =
  let old = !a in
  a := !b;
  b := old

(* The reference has to be made outside the inner function. Inside it, every call
   would start again with a new one. *)
let make_counter () =
  let count = ref 0 in
  fun () ->
    incr count;
    !count

let make_average () =
  let sum = ref 0. and count = ref 0 in
  let add amount =
    sum := !sum +. amount;
    incr count
  in
  let average () = if !count = 0 then 0. else !sum /. float_of_int !count in
  (add, average)

(* Tests *)
let () = increment ()
let () = increment ()
let () = assert (!counter = 2)

let a = ref "left"
let b = ref "right"
let () = swap a b
let () = assert (!a = "right" && !b = "left")

let next = make_counter ()
let other = make_counter ()
let () = assert (next () = 1)
let () = assert (next () = 2)
(* Two counters don't share a count, but two names for one counter do. *)
let () = assert (other () = 1)
let same = next
let () = assert (same () = 3)

let add, average = make_average ()
let () = assert (average () = 0.)
let () = add 1.
let () = add 4.
let () = assert (average () = 2.5)
