module type BOX = sig
  type item
  type t
  val wrap : item -> t
  val unwrap : t -> item
end

module Make_box (Item : sig type t end) : BOX with type item = Item.t = struct
  type item = Item.t
  type t = item
  let wrap item = item
  let unwrap box = box
end

module type COMPARABLE = sig
  type t
  val compare : t -> t -> int
end

(* A set holds each element once. *)
module type SET = sig
  type elt
  type t
  val empty : t
  val add : elt -> t -> t
  val mem : elt -> t -> bool
  val union : t -> t -> t

  (* From small to large. *)
  val elements : t -> elt list
end

(* If t were visible, someone could use an unsorted list as a set, and mem would
   give wrong answers. *)
module Make_set (Item : COMPARABLE) : SET with type elt = Item.t = struct
  type elt = Item.t
  type t = elt list

  let empty = []

  let rec add x set =
    match set with
    | [] -> [ x ]
    | first :: rest ->
        let order = Item.compare x first in
        if order = 0 then set
        else if order < 0 then x :: set
        else first :: add x rest

  let mem x set = List.exists (fun y -> Item.compare x y = 0) set
  let union a b = List.fold_left (fun set x -> add x set) a b
  let elements set = set
end

(* Tests *)
module Int_box = Make_box (Int)
let () = assert (Int_box.unwrap (Int_box.wrap 5) = 5)

module Int_set = Make_set (Int)
let small = Int_set.(empty |> add 3 |> add 1 |> add 2 |> add 3)
let () = assert (Int_set.elements small = [ 1; 2; 3 ])
let () = assert (Int_set.elements Int_set.empty = [])
let () = assert (Int_set.mem 2 small && not (Int_set.mem 4 small))
let large = Int_set.(union small (empty |> add 2 |> add 9))
let () = assert (Int_set.elements large = [ 1; 2; 3; 9 ])

(* This order ignores uppercase and lowercase, so "Ox" and "ox" are the same. *)
module Word_set = Make_set (struct
  type t = string
  let compare a b = compare (String.lowercase_ascii a) (String.lowercase_ascii b)
end)
let words = Word_set.(empty |> add "Yak" |> add "Ox" |> add "ox" |> add "camel")
let () = assert (List.length (Word_set.elements words) = 3)
let () = assert (Word_set.mem "OX" words)
