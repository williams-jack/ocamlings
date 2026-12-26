(* A map connects keys to values. [Map.Make] is a functor, and you give it the
   module of the key type:

     module Int_map = Map.Make (Int)

     let names = Int_map.(empty |> add 1 "one" |> add 2 "two")
     let one = Int_map.find_opt 1 names            is Some "one"
     let pairs = Int_map.bindings names            is [(1, "one"); (2, "two")]

   Useful too: [remove key map], [mem key map] and [fold f map start], in which
   [f] gets a key, its value and the result so far. A map never changes, so [add]
   returns a new map. *)

module String_map = Map.Make (String)

(* TODO: Add [amount] to what is already in stock, instead of replacing it. A
   missing item counts as 0. *)
let restock item amount stock = String_map.add item amount stock

(* TODO: Turn a delivery, which is a list of pairs of an item and an amount, into
   stock. An item can be in the list several times. *)
let of_delivery pairs = failwith "TODO"

(* TODO: Return how many things there are of all items together. *)
let total stock = failwith "TODO"

(* TODO: Take [amount] things out of the stock. Return Ok with the new stock, or
   [Error "only 2 left"], with the right number, if there aren't enough. An item
   that runs out is removed from the map. *)
let sell item amount stock = failwith "TODO"

(* TODO: Turn the map around: for each amount, list the items of which there are
   that many, in alphabetical order. This needs a second kind of map, with ints as
   its keys. *)
module Int_map = Map.Make (Int)

let by_amount stock = failwith "TODO"

(* Tests *)
let stock = String_map.(empty |> add "apples" 3 |> add "pears" 5)
let restocked = restock "apples" 2 stock
let () = assert (String_map.find "apples" restocked = 5)
let () = assert (String_map.find "plums" (restock "plums" 4 stock) = 4)
(* A map never changes: [restock] returns a new one. *)
let () = assert (String_map.find "apples" stock = 3)
(* Don't compare maps with =. Compare their bindings. *)
let delivery = of_delivery [ ("pears", 1); ("apples", 2); ("pears", 4) ]
let () = assert (String_map.bindings delivery = [ ("apples", 2); ("pears", 5) ])
let () = assert (total stock = 8 && total String_map.empty = 0)
let sold item amount = Result.map String_map.bindings (sell item amount stock)
let () = assert (sold "pears" 1 = Ok [ ("apples", 3); ("pears", 4) ])
let () = assert (sold "apples" 3 = Ok [ ("pears", 5) ])
let () = assert (sold "apples" 4 = Error "only 3 left")
let () = assert (sold "plums" 1 = Error "only 0 left")
let groups = by_amount (of_delivery [ ("figs", 2); ("apples", 2); ("pears", 5) ])
let () =
  assert (
    Int_map.bindings groups
    = [ (2, [ "apples"; "figs" ]); (5, [ "pears" ]) ])
