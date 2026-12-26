let numbers = [ 1; 2; 3 ]
let with_zero = 0 :: numbers
let longer = numbers @ [ 4; 5 ]
let numbers_again = 1 :: 2 :: 3 :: []

(* 1, 2, 3 is one value with three parts, so that list has one element. *)
let length_of_pairs = 2
let length_of_commas = 1
let length_of_nested = 2

let wrap x list = (x :: list) @ [ x ]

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
