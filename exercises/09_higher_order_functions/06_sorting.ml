(* [List.sort] takes a function that compares two elements. It returns a negative
   number if the first one comes first, a positive number if the second one does,
   and 0 if they are equal. The built-in [compare] works for ints, strings, tuples
   and more:

     compare 1 2                      is negative
     compare "b" "a"                  is positive
     compare (1, "b") (1, "a")        looks at the second halves, because the first
                                      ones are equal *)

type player = { name : string; score : int }

(* TODO: Sort from largest to smallest. Do not use List.rev. *)
let descending numbers = List.sort compare numbers

(* TODO: Sort from shortest to longest. *)
let by_length words = List.sort compare words

(* TODO: Sort the players from the highest score to the lowest. Players with the
   same score are in alphabetical order. *)
let leaderboard players = failwith "TODO"

(* TODO: Return the names of the best [n] players, or of all of them if there are
   fewer. List.filteri works like List.filter, but its function also gets the
   position. *)
let top n players = failwith "TODO"

(* TODO: Return the median: the middle number after sorting, or None for an empty
   list. For an even number of elements, use the first of the two in the middle.
   List.nth list i returns the element at position [i]. *)
let median numbers = failwith "TODO"

(* Tests *)
let () = assert (descending [ 2; 3; 1 ] = [ 3; 2; 1 ])
let () = assert (by_length [ "camel"; "ox"; "yak" ] = [ "ox"; "yak"; "camel" ])
let ada = { name = "Ada"; score = 7 }
let bob = { name = "Bob"; score = 9 }
let cleo = { name = "Cleo"; score = 7 }
let () = assert (leaderboard [ cleo; ada; bob ] = [ bob; ada; cleo ])
let () = assert (top 2 [ cleo; ada; bob ] = [ "Bob"; "Ada" ])
let () = assert (top 9 [ cleo; ada ] = [ "Ada"; "Cleo" ])
let () = assert (top 0 [ cleo; ada ] = [])
let () = assert (median [ 9; 1; 5 ] = Some 5)
let () = assert (median [ 9; 1; 5; 3 ] = Some 3)
let () = assert (median [] = None)
