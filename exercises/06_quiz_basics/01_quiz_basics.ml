(* You are writing the till for a small café. An order is a list of items, such as
   [ "tea"; "cake" ]. All prices are whole numbers of cents.

   Work from top to bottom, because later functions use earlier ones. Do not use
   the List module: write the recursion yourself. *)

(* TODO 1: A coffee costs 300, a tea 250 and a cake 425. Anything else costs 0. *)
let price_of item = failwith "TODO"

(* TODO 2: Add up the prices of all the items. *)
let subtotal items = failwith "TODO"

(* TODO 3: Count how many times [item] is in the order. *)
let count item items = failwith "TODO"

(* TODO 4: Every third coffee is free. Return how much to take off the order. *)
let discount items = failwith "TODO"

(* TODO 5: Write an amount of cents as a price: 5 becomes "$0.05". *)
let format_cents cents = failwith "TODO"

(* TODO 6: Describe the order in lines. When the same item comes several times in
   a row, write it once, with the number of times behind it: ["tea"; "tea";
   "cake"; "tea"] becomes ["tea x2"; "cake"; "tea"]. *)
let summarize items = failwith "TODO"

(* TODO 7: Return the text of the receipt: the lines of the summary, then
   "discount" if there is one, then "tip" if there is one, and then the total:

     coffee x3
     discount -$3.00
     tip $1.00
     total $7.00

   The tip is an optional parameter of 0 cents by default. There is a "\n" between
   the lines, but not at the end. An empty order gives "nothing ordered". *)
let receipt items = failwith "TODO"

(* Tests *)
let () = assert (price_of "coffee" = 300 && price_of "cake" = 425)
let () = assert (price_of "piano" = 0)
let () = assert (subtotal [] = 0)
let () = assert (subtotal [ "tea"; "cake"; "piano" ] = 675)
let () = assert (count "tea" [ "tea"; "cake"; "tea" ] = 2)
let () = assert (count "tea" [] = 0)
let () = assert (discount [ "coffee"; "coffee"; "tea" ] = 0)
let () = assert (discount [ "coffee"; "tea"; "coffee"; "coffee" ] = 300)
let () =
  assert (discount [ "coffee"; "coffee"; "coffee"; "coffee"; "coffee" ] = 300)
let () = assert (format_cents 1999 = "$19.99")
let () = assert (format_cents 5 = "$0.05")
let () = assert (summarize [] = [])
let () =
  assert (summarize [ "tea"; "tea"; "cake"; "tea" ] = [ "tea x2"; "cake"; "tea" ])
let () = assert (summarize [ "tea"; "tea"; "tea" ] = [ "tea x3" ])
let () = assert (receipt [] = "nothing ordered")
let () = assert (receipt [ "tea"; "cake" ] = "tea\ncake\ntotal $6.75")
let () = assert (receipt ~tip:50 [ "tea" ] = "tea\ntip $0.50\ntotal $3.00")
let () =
  assert (
    receipt ~tip:100 [ "coffee"; "coffee"; "coffee" ]
    = "coffee x3\ndiscount -$3.00\ntip $1.00\ntotal $7.00")
