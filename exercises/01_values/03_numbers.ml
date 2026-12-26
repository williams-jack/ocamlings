(* OCaml has separate operators for int and float, and never converts between the
   two for you:

     int:    7 + 2    7 - 2    7 * 2    7 / 2     7 mod 2
     float:  7. +. 2. 7. -. 2. 7. *. 2. 7. /. 2.

   [7 / 2] is 3, and [7 mod 2] is the remainder, 1. To convert, call
   [float_of_int] or [int_of_float]. *)

let price = 2.75
let quantity = 3

(* TODO: Fix [total] without changing [price] or [quantity]. *)
let total = price * quantity

(* TODO: Drop the part after the decimal point, to get an int. *)
let whole_total = total

(* TODO: Return the average of three ints, as a float. *)
let average a b c = failwith "TODO"

(* TODO: [items] things go into boxes that hold [size] each. Return how many boxes
   are full, and how many things are left over. Use ints only. *)
let full_boxes items size = failwith "TODO"
let left_over items size = failwith "TODO"

(* TODO: Return how many boxes you need to pack everything, so round up. Use ints
   only, and do not use [if]. *)
let boxes_needed items size = failwith "TODO"

(* Tests *)
let () = assert (total = 8.25)
let () = assert (whole_total = 8)
let () = assert (average 1 2 3 = 2.)
let () = assert (average 1 2 2 > 1.66 && average 1 2 2 < 1.67)
let () = assert (full_boxes 17 5 = 3)
let () = assert (left_over 17 5 = 2)
let () = assert (boxes_needed 17 5 = 4)
let () = assert (boxes_needed 16 5 = 4)
(* An exact division needs no extra box. *)
let () = assert (boxes_needed 15 5 = 3)
let () = assert (boxes_needed 0 5 = 0)
