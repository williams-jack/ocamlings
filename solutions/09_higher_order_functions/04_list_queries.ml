let all_positive list = List.for_all (fun n -> n > 0) list
let contains_zero list = List.exists (fun n -> n = 0) list
let numbers_in texts = List.filter_map int_of_string_opt texts

let first_longer length words =
  List.find_opt (fun word -> String.length word > length) words

let passed_and_failed scores = List.partition (fun score -> score >= 50) scores

(* concat_map is what a loop inside a loop is in other languages. *)
let combine a b = List.concat_map (fun x -> List.map (fun y -> (x, y)) b) a

let is_subset small large = List.for_all (fun x -> List.mem x large) small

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
