(* A list holds any number of values of the same type:

     [ 1; 2; 3 ]             semicolons between the elements
     []                      the empty list
     0 :: [ 1; 2 ]           is [0; 1; 2]: puts one element at the front
     [ 1; 2 ] @ [ 3; 4 ]     is [1; 2; 3; 4]: joins two lists

   Lists never change. [::] and [@] give you a new list. *)

(* TODO: Make a list of three ints. Change only the separators. *)
let numbers = [ 1, 2, 3 ]

(* TODO: Swap the two operators, to get [0; 1; 2; 3] and [1; 2; 3; 4; 5]. *)
let with_zero = 0 @ numbers
let longer = numbers :: [ 4; 5 ]

(* TODO: [1; 2; 3] is short for something longer. Write the same list again, but
   use only the numbers, [::] and []. *)
let numbers_again = []

(* TODO: Replace each -1 with the length that you expect. *)
let length_of_pairs = -1 (* List.length [ (1, 2); (3, 4) ] *)
let length_of_commas = -1 (* List.length [ 1, 2, 3 ] *)
let length_of_nested = -1 (* List.length [ [ 1; 2; 3 ]; [] ] *)

(* TODO: Put [x] at both ends of the list. *)
let wrap x list = failwith "TODO"

(* Tests *)
let () = assert (List.length numbers = 3)
let () = assert (with_zero = [ 0; 1; 2; 3 ])
let () = assert (longer = [ 1; 2; 3; 4; 5 ])
let () = assert (numbers_again = numbers)
let () = assert (length_of_pairs = List.length [ (1, 2); (3, 4) ])
let () = assert (length_of_commas = List.length [ (1, 2, 3) ])
let () = assert (length_of_nested = List.length [ [ 1; 2; 3 ]; [] ])
let () = assert (wrap 0 [ 1; 2 ] = [ 0; 1; 2; 0 ])
let () = assert (wrap "-" [] = [ "-"; "-" ])
