(* A variant type lists every value that its type can have:

     type direction = North | East | South | West

   These values are called constructors, and start with a capital letter. A
   [match] without [_] is worth a lot here: when you add a constructor, the
   compiler warns you about every match that doesn't handle it yet. *)

(* TODO: Make this compile. Change only the type. *)
type light =
  | Red
  | Green

let next light =
  match light with
  | Red -> Green
  | Green -> Yellow
  | Yellow -> Red

(* TODO: Return how long each light lasts: red 30 seconds, green 25 and yellow
   5. *)
let seconds light = failwith "TODO"

(* TODO: A light that is broken flashes. Add a constructor [Flashing] to the type,
   and let the compiler show you what else to change. A flashing light lasts 0
   seconds, and the next light is always flashing too. Do not use _ in either
   function. *)

(* TODO: Return the light after [n] changes. *)
let rec after n light = failwith "TODO"

(* TODO: How many seconds does it take until [light] turns red? This is 0 if it is
   red already, and -1 if it never happens. *)
let rec until_red light = failwith "TODO"

(* Tests *)
let () = assert (next Red = Green)
let () = assert (next (next Red) = Yellow)
let () = assert (next Flashing = Flashing)
let () = assert (seconds Red = 30 && seconds Green = 25)
let () = assert (seconds Yellow = 5 && seconds Flashing = 0)
let () = assert (after 0 Green = Green)
let () = assert (after 4 Green = Yellow)
let () = assert (after 100 Flashing = Flashing)
let () = assert (until_red Red = 0)
let () = assert (until_red Green = 30)
let () = assert (until_red Yellow = 5)
let () = assert (until_red Flashing = -1)
