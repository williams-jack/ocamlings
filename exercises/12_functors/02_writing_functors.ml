(* Inside a functor, you know only what the signature of the parameter says. Here
   that is a type and a way to compare two values of it. That is enough to find
   the largest one or to sort a list, for any type and in any order that you like.

   String, Int and many other modules have a [t] and a [compare], so you can use
   them as the argument. *)

module type COMPARABLE = sig
  type t
  val compare : t -> t -> int
end

module Order (Item : COMPARABLE) = struct
  (* TODO: Use the ordering that [Item] defines. Change only the condition. *)
  let larger a b = if a > b then a else b

  (* TODO: Return the largest element of a list, if there is one. *)
  let largest list = failwith "TODO"

  (* TODO: Sort a list from small to large. *)
  let sort list = failwith "TODO"

  (* TODO: Is the list in order already? Equal neighbours are fine. *)
  let rec is_sorted list = failwith "TODO"
end

(* TODO: Write a functor [Reverse] that takes a COMPARABLE and returns one for the
   same type, with the opposite order. The tests use it, so the file only compiles
   once you have at least started on it. *)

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
