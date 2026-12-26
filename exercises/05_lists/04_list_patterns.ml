(* Patterns can look further into a list than the first element:

     []                  the empty list
     [ x ]               exactly one element
     [ x; y ]            exactly two elements
     x :: y :: rest      two or more elements

   To use the whole list and its parts, name it with [as]:
   [| first :: (second :: _ as rest) -> ...], where rest starts with second. *)

(* TODO: Return the second element, or [default] if there is none. Add one
   case. *)
let second list default =
  match list with
  | _ -> default

(* TODO: Check the whole list, not only the first pair. Change only the last
   line. *)
let rec is_sorted list =
  match list with
  | [] | [ _ ] -> true
  | a :: b :: rest -> a <= b

(* TODO: Return the last element, or [default] if the list is empty. *)
let rec last list default = failwith "TODO"

(* TODO: Where the same element comes several times in a row, keep only one of
   them: [1; 1; 2; 1] becomes [1; 2; 1]. *)
let rec squeeze list = failwith "TODO"

(* TODO: Return the differences between neighbours: [1; 4; 2] gives [3; -2]. A
   list with fewer than two elements has none. *)
let rec differences list = failwith "TODO"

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
