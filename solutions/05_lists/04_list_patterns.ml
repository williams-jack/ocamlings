let second list default =
  match list with
  | _ :: x :: _ -> x
  | _ -> default

(* b goes back into the list, because it still has to be compared with the next
   element. *)
let rec is_sorted list =
  match list with
  | [] | [ _ ] -> true
  | a :: b :: rest -> a <= b && is_sorted (b :: rest)

let rec last list default =
  match list with
  | [] -> default
  | [ x ] -> x
  | _ :: rest -> last rest default

let rec squeeze list =
  match list with
  | a :: (b :: _ as rest) -> if a = b then squeeze rest else a :: squeeze rest
  | short -> short

let rec differences list =
  match list with
  | a :: (b :: _ as rest) -> (b - a) :: differences rest
  | _ -> []

(* Tests *)
let () = assert (second [ 1; 2; 3 ] 0 = 2)
let () = assert (second [ 1; 2 ] 0 = 2)
let () = assert (second [ 1 ] 0 = 0)
let () = assert (is_sorted [ 1; 2; 2; 5 ])
let () = assert (not (is_sorted [ 1; 5; 2 ]))
let () = assert (not (is_sorted [ 1; 2; 5; 4 ]))
let () = assert (last [ 1; 2; 3 ] 0 = 3)
let () = assert (last [] 0 = 0)
let () = assert (squeeze [ 1; 1; 2; 1 ] = [ 1; 2; 1 ])
let () = assert (squeeze [ 5; 5; 5; 5 ] = [ 5 ])
let () = assert (squeeze [ "a" ] = [ "a" ])
let () = assert (differences [ 1; 4; 2 ] = [ 3; -2 ])
let () = assert (differences [ 7 ] = [])
