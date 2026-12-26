(* The List module has functions for the questions that you ask most often:

     List.exists f list         does any element pass the test?
     List.for_all f list        do all of them pass?
     List.find_opt f list       the first one that passes, as an option
     List.partition f list      a pair: those that pass, and those that don't
     List.filter_map f list     as you wrote it in the last exercise
     List.concat_map f list     [f] returns a list for each element, and all of
                                those lists are joined *)

(* TODO: For these three, change only the names of the List functions. *)

let all_positive list = List.exists (fun n -> n > 0) list

let contains_zero list = List.for_all (fun n -> n = 0) list

(* This should return the numbers among the texts, as ints. *)
let numbers_in texts = List.map int_of_string_opt texts

(* TODO: Return the first word that is longer than [length], if there is one. *)
let first_longer length words = failwith "TODO"

(* TODO: Return a pair of lists: the scores of 50 and up, and the others. *)
let passed_and_failed scores = failwith "TODO"

(* TODO: Return every combination of an element of [a] and an element of [b], as
   pairs. [combine [1; 2] ["x"; "y"]] is [(1, "x"); (1, "y"); (2, "x"); (2,
   "y")]. *)
let combine a b = failwith "TODO"

(* TODO: Is every element of [small] also in [large]? List.mem x list tells you
   whether [x] is in a list. *)
let is_subset small large = failwith "TODO"

(* Tests *)
let () = assert (all_positive [ 1; 2 ] && not (all_positive [ 1; -2 ]))
let () = assert (contains_zero [ 1; 0 ] && not (contains_zero [ 1; 2 ]))
(* In an empty list, nothing fails the test and nothing passes it. *)
let () = assert (all_positive [] && not (contains_zero []))
let () = assert (numbers_in [ "1"; "two"; "3" ] = [ 1; 3 ])
let () = assert (first_longer 3 [ "ox"; "camel"; "sheep" ] = Some "camel")
let () = assert (first_longer 9 [ "ox"; "camel" ] = None)
let () = assert (passed_and_failed [ 80; 49; 50 ] = ([ 80; 50 ], [ 49 ]))
let () =
  assert (
    combine [ 1; 2 ] [ "x"; "y" ]
    = [ (1, "x"); (1, "y"); (2, "x"); (2, "y") ])
let () = assert (combine [ 1; 2 ] [] = [])
let () = assert (is_subset [ 1; 3 ] [ 3; 2; 1 ])
let () = assert (not (is_subset [ 1; 4 ] [ 3; 2; 1 ]))
let () = assert (is_subset [] [ 1 ])
