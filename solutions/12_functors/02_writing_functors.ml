module type COMPARABLE = sig
  type t
  val compare : t -> t -> int
end

module Order (Item : COMPARABLE) = struct
  let larger a b = if Item.compare a b > 0 then a else b

  let largest list =
    match list with
    | [] -> None
    | first :: rest -> Some (List.fold_left larger first rest)

  let sort list = List.sort Item.compare list

  let rec is_sorted list =
    match list with
    | a :: (b :: _ as rest) -> Item.compare a b <= 0 && is_sorted rest
    | _ -> true
end

(* Its result fits COMPARABLE again, so you can give it to another functor. *)
module Reverse (Item : COMPARABLE) = struct
  type t = Item.t
  let compare a b = Item.compare b a
end

(* Tests *)
module By_length = Order (struct
  type t = string
  let compare a b = compare (String.length a) (String.length b)
end)

let () = assert (By_length.larger "aaa" "zz" = "aaa")
let () = assert (By_length.larger "zz" "aaa" = "aaa")
let () = assert (By_length.largest [ "ox"; "camel"; "yak" ] = Some "camel")
let () = assert (By_length.largest [] = None)
let () =
  assert (By_length.sort [ "camel"; "ox"; "yak" ] = [ "ox"; "yak"; "camel" ])
let () = assert (By_length.is_sorted [ "z"; "a"; "bb" ])
let () = assert (not (By_length.is_sorted [ "bb"; "z"; "aaa" ]))

module Alphabetical = Order (String)
let () = assert (Alphabetical.largest [ "ox"; "camel"; "yak" ] = Some "yak")

module Descending = Order (Reverse (Int))
let () = assert (Descending.sort [ 2; 3; 1 ] = [ 3; 2; 1 ])
let () = assert (Descending.largest [ 2; 3; 1 ] = Some 1)

module Twice_reversed = Order (Reverse (Reverse (Int)))
let () = assert (Twice_reversed.sort [ 2; 3; 1 ] = [ 1; 2; 3 ])
