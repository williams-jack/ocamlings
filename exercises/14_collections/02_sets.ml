(* A set holds each element at most once, and finds it quickly. [Set.Make] is a
   functor, just like [Map.Make]:

     module Int_set = Set.Make (Int)

     let small = Int_set.of_list [ 3; 1; 3 ]
     let list = Int_set.elements small             is [1; 3]

   Useful too: [mem x set], [add x set], [cardinal set] for the number of
   elements, and [union], [inter] and [diff] for two sets. *)

(* TODO: Make a module for sets of strings. *)
module String_set = Set

(* TODO: Count each word only once. Use a set. *)
let count_distinct words = List.length words

(* TODO: Return the words that are in both lists, once each and in alphabetical
   order. *)
let common a b = failwith "TODO"

(* TODO: [needed] and [present] are lists of ingredients. Return those that you
   still have to buy, once each and in alphabetical order. *)
let shopping_list ~needed ~present = failwith "TODO"

(* TODO: Return the first word that comes up for the second time, if there is one.
   In ["a"; "b"; "b"; "a"] that is "b". Go through the list only once. *)
let first_repeated words = failwith "TODO"

(* Tests *)
let () = assert (count_distinct [ "a"; "b"; "a" ] = 2)
let () = assert (count_distinct [] = 0)
let () = assert (String_set.mem "x" (String_set.of_list [ "x"; "y" ]))
let () = assert (common [ "c"; "a"; "b"; "a" ] [ "a"; "c"; "d" ] = [ "a"; "c" ])
let () = assert (common [ "a" ] [] = [])
let () =
  assert (
    shopping_list ~needed:[ "salt"; "flour"; "eggs" ] ~present:[ "salt"; "tea" ]
    = [ "eggs"; "flour" ])
let () = assert (first_repeated [ "a"; "b"; "b"; "a" ] = Some "b")
let () = assert (first_repeated [ "a"; "b" ] = None)
let () = assert (first_repeated [] = None)
