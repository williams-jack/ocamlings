type light =
  | Red
  | Green
  | Yellow
  | Flashing

let next light =
  match light with
  | Red -> Green
  | Green -> Yellow
  | Yellow -> Red
  | Flashing -> Flashing

let seconds light =
  match light with
  | Red -> 30
  | Green -> 25
  | Yellow -> 5
  | Flashing -> 0

let rec after n light = if n = 0 then light else after (n - 1) (next light)

(* A flashing light needs a case of its own: going on to the next light would
   never end. *)
let rec until_red light =
  match light with
  | Red -> 0
  | Flashing -> -1
  | Green | Yellow -> seconds light + until_red (next light)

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
