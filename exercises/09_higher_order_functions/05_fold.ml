(* A fold goes through a list and carries a result along. [List.fold_left f start
   list] calls [f] with the result so far and the next element:

     List.fold_left ( + ) 0 [ 1; 2; 3 ]
       = ((0 + 1) + 2) + 3

   This is the loop with an accumulator that you wrote by hand in topics 04 and
   05. [List.fold_right f list start] works from the other end: 1 + (2 + (3 +
   0)). *)

(* TODO: Multiply all the numbers. Change only the starting value. *)
let product list = List.fold_left ( * ) 0 list

(* TODO: Find the length of the longest word. Change only the function given to
   the fold. *)
let longest words = List.fold_left (fun best word -> String.length word) 0 words

(* TODO: Write the next four functions with List.fold_left, and without any other
   List function. *)

(* TODO: Count the elements that pass the test. *)
let count_if test list = failwith "TODO"

(* TODO: Reverse the list. *)
let reverse list = failwith "TODO"

(* TODO: Return the largest element, if there is one. *)
let largest list = failwith "TODO"

(* TODO: Return the average of a list of floats, or None for an empty list. Go
   through the list only once, so carry two things along. *)
let average list = failwith "TODO"

(* TODO: Write List.map with List.fold_right. *)
let map f list = failwith "TODO"

(* Tests *)
let () = assert (product [ 2; 3; 4 ] = 24)
let () = assert (product [] = 1)
let () = assert (longest [ "fold"; "camel"; "ml" ] = 5)
let () = assert (longest [] = 0)
let () = assert (count_if (fun n -> n > 1) [ 1; 2; 3 ] = 2)
let () = assert (reverse [ 1; 2; 3 ] = [ 3; 2; 1 ])
let () = assert (largest [ -5; -2; -8 ] = Some (-2))
let () = assert (largest [] = None)
let () = assert (average [ 1.; 2.; 6. ] = Some 3.)
let () = assert (average [] = None)
let () = assert (map string_of_int [ 1; 2; 3 ] = [ "1"; "2"; "3" ])
