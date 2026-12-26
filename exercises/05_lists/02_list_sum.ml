(* A list is either empty or a first element in front of another list, so
   functions on lists nearly always have two cases:

     let rec count_zeros list =
       match list with
       | [] -> 0
       | first :: rest -> (if first = 0 then 1 else 0) + count_zeros rest

   Use this shape for every function here, and do not use the List module. *)

(* TODO: Add up every element. *)
let rec sum list =
  match list with
  | [] -> failwith "TODO"
  | first :: rest -> failwith "TODO"

(* TODO: Count the elements. *)
let rec length list = failwith "TODO"

(* TODO: Is [x] in the list? *)
let rec contains x list = failwith "TODO"

(* TODO: Return the largest element, or [default] if the list is empty. A list of
   negative numbers has a negative answer, whatever [default] is. *)
let rec largest list ~default = failwith "TODO"

(* Tests *)
let () = assert (sum [] = 0)
let () = assert (sum [ 1; 2; 3; 4 ] = 10)
let () = assert (length [] = 0)
let () = assert (length [ "a"; "b"; "c" ] = 3)
let () = assert (contains 3 [ 1; 2; 3 ])
let () = assert (not (contains 4 [ 1; 2; 3 ]))
let () = assert (not (contains "a" []))
let () = assert (largest [ 3; 9; 4 ] ~default:0 = 9)
let () = assert (largest [] ~default:7 = 7)
let () = assert (largest [ -5; -2; -8 ] ~default:0 = -2)
