let price_of item =
  match item with
  | "coffee" -> 300
  | "tea" -> 250
  | "cake" -> 425
  | _ -> 0

let rec subtotal items =
  match items with
  | [] -> 0
  | item :: rest -> price_of item + subtotal rest

let rec count item items =
  match items with
  | [] -> 0
  | first :: rest -> (if first = item then 1 else 0) + count item rest

(* Dividing ints drops the remainder, which is just what "every third" needs. *)
let discount items = count "coffee" items / 3 * price_of "coffee"
let format_cents cents = Printf.sprintf "$%d.%02d" (cents / 100) (cents mod 100)

(* [times] says how often the first item has been seen already. *)
let summarize items =
  let describe item times =
    if times = 1 then item else Printf.sprintf "%s x%d" item times
  in
  let rec loop times items =
    match items with
    | [] -> []
    | a :: b :: rest when a = b -> loop (times + 1) (b :: rest)
    | item :: rest -> describe item times :: loop 1 rest
  in
  loop 1 items

let receipt ?(tip = 0) items =
  if items = [] then "nothing ordered"
  else
    let off = discount items in
    let discount_lines =
      if off = 0 then [] else [ "discount -" ^ format_cents off ]
    in
    let tip_lines = if tip = 0 then [] else [ "tip " ^ format_cents tip ] in
    let total = subtotal items - off + tip in
    summarize items @ discount_lines @ tip_lines @ [ "total " ^ format_cents total ]
    |> String.concat "\n"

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
