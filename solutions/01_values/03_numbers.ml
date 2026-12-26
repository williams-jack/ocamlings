let price = 2.75
let quantity = 3

let total = price *. float_of_int quantity
let whole_total = int_of_float total

(* Add before converting: that way there is only one conversion to write. *)
let average a b c = float_of_int (a + b + c) /. 3.

let full_boxes items size = items / size
let left_over items size = items mod size

(* Adding size - 1 first pushes every partly full box over to the next number,
   but leaves an exact division alone. *)
let boxes_needed items size = (items + size - 1) / size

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
