module String_map = Map.Make (String)

let available item stock = Option.value (String_map.find_opt item stock) ~default:0

let restock item amount stock =
  String_map.add item (available item stock + amount) stock

let of_delivery pairs =
  List.fold_left
    (fun stock (item, amount) -> restock item amount stock)
    String_map.empty pairs

let total stock = String_map.fold (fun _ amount sum -> amount + sum) stock 0

let sell item amount stock =
  let left = available item stock - amount in
  if left < 0 then Error (Printf.sprintf "only %d left" (available item stock))
  else if left = 0 then Ok (String_map.remove item stock)
  else Ok (String_map.add item left stock)

(* fold visits the keys from small to large. Each item goes to the front of its
   list, so the lists have to be reversed at the end. *)
module Int_map = Map.Make (Int)

let by_amount stock =
  let add item amount groups =
    let items = Option.value (Int_map.find_opt amount groups) ~default:[] in
    Int_map.add amount (item :: items) groups
  in
  String_map.fold add stock Int_map.empty |> Int_map.map List.rev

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
