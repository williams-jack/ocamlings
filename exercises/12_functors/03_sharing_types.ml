(* If a functor has a signature for its result, the types in that signature become
   abstract. That is good for a type that you want to hide, but not for one that
   the caller already knows. [with type] adds that fact to a signature:

     module Make (Key : KEY) : TABLE with type key = Key.t = struct ...

   Without it, you would get errors such as "this expression has type int but an
   expression was expected of type Table.key". *)

module type BOX = sig
  type item
  type t
  val wrap : item -> t
  val unwrap : t -> item
end

(* TODO: Let the outside know that [item] is the same as Item.t. Keep [: BOX],
   and change only the first line of the functor. *)
module Make_box (Item : sig type t end) : BOX = struct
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

(* TODO: Write the functor [Make_set], which takes a COMPARABLE and returns a SET.
   Use a sorted list to store the elements. Two elements are the same if
   [Item.compare] returns 0. Show the outside what [elt] is, but keep [t]
   hidden. *)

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
