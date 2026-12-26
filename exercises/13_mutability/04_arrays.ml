(* An array has a fixed length, and you can read and change any element right
   away:

     let squares = [| 1; 4; 9 |]
     squares.(0)                       is 1
     squares.(2) <- 10                 changes the last element
     Array.make 3 0                    is [|0; 0; 0|]
     Array.init 3 (fun i -> i * i)     is [|0; 1; 4|]

   Positions go from 0 to the length minus 1. Any other position raises an
   exception. *)

(* TODO: Make this an array. Only add characters. *)
let numbers = [ 1; 2; 3 ]

(* TODO: Double every element in place. Change only the limits of the loop. *)
let double_all array =
  for i = 1 to Array.length array do
    array.(i) <- array.(i) * 2
  done

(* TODO: Swap the elements at positions [i] and [j]. *)
let swap array i j = failwith "TODO"

(* TODO: Reverse the array in place. Use [swap]. *)
let reverse array = failwith "TODO"

(* TODO: Sort the array in place, without Array.sort. For each position, starting
   with the first, find the smallest element from there to the end, and swap it
   into that position. *)
let sort array = failwith "TODO"

(* TODO: This should make a grid of zeros, but if you change one row, all the
   others change too. Fix it with Array.make_matrix or Array.init. *)
let make_grid ~rows ~columns = Array.make rows (Array.make columns 0)

(* Tests *)
let () = double_all numbers
let () = assert (numbers = [| 2; 4; 6 |])
let () = swap numbers 0 2
let () = assert (numbers = [| 6; 4; 2 |])

let reversed list =
  let array = Array.of_list list in
  reverse array;
  Array.to_list array
let () = assert (reversed [ 1; 2; 3 ] = [ 3; 2; 1 ])
let () = assert (reversed [ 1; 2; 3; 4 ] = [ 4; 3; 2; 1 ])
let () = assert (reversed [ 1; 2 ] = [ 2; 1 ])
let () = assert (reversed [ 1 ] = [ 1 ] && reversed [] = [])

let sorted list =
  let array = Array.of_list list in
  sort array;
  Array.to_list array
let () = assert (sorted [ 3; 1; 2; 1 ] = [ 1; 1; 2; 3 ])
let () = assert (sorted [ 1 ] = [ 1 ] && sorted [] = [])

let grid = make_grid ~rows:2 ~columns:3
let () = grid.(0).(1) <- 5
let () = assert (grid = [| [| 0; 5; 0 |]; [| 0; 0; 0 |] |])
