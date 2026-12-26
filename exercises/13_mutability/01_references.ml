(* Most values never change. A reference is a box whose content you can replace:

     let count = ref 0            makes the box
     !count                       reads it
     count := !count + 1          puts something else in it

   [!] has nothing to do with "not". And [=] only compares: it never changes
   anything. If two names stand for the same box, a change through one is visible
   through the other. *)

let counter = ref 0

(* TODO: Add one to the counter. Change only the operators. *)
let increment () = counter = counter + 1

(* TODO: Swap the contents of two references. *)
let swap a b = failwith "TODO"

(* TODO: Return a function that gives 1 at the first call, 2 at the second and so
   on. Each call of [make_counter] starts a new count, and nobody else can change
   it. *)
let make_counter () = failwith "TODO"

(* TODO: Return a pair of functions. The first one adds an amount, and the second
   one returns the average of all the amounts so far as a float, or 0. if there
   are none. *)
let make_average () = failwith "TODO"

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
