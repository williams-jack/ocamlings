(* To build a list, put something in front of the result of the recursive call:

     let rec double_all list =
       match list with
       | [] -> []
       | first :: rest -> (first * 2) :: double_all rest

   Leave an element out by returning only the recursive call. Do not use the List
   module here. *)

(* TODO: Add one to every element. Change only the last line. *)
let rec increment_all list =
  match list with
  | [] -> []
  | first :: rest -> increment_all rest

(* TODO: List the numbers from [low] to [high], with both limits. If [low] is
   larger than [high], the list is empty. *)
let rec range low high = failwith "TODO"

(* TODO: Remove every [x] from the list. *)
let rec without x list = failwith "TODO"

(* TODO: Take elements from both lists in turn, starting with the first list. When
   one list runs out, the rest of the other one follows. Match on the pair
   [(a, b)]. *)
let rec interleave a b = failwith "TODO"

(* Tests *)
let () = assert (increment_all [] = [])
let () = assert (increment_all [ 1; 2; 3 ] = [ 2; 3; 4 ])
let () = assert (range 1 5 = [ 1; 2; 3; 4; 5 ])
let () = assert (range 3 3 = [ 3 ])
let () = assert (range 4 3 = [])
let () = assert (without 2 [ 1; 2; 3; 2 ] = [ 1; 3 ])
let () = assert (without 2 [ 2; 2 ] = [])
let () = assert (without "x" [ "a" ] = [ "a" ])
let () = assert (interleave [ 1; 3; 5 ] [ 2; 4; 6 ] = [ 1; 2; 3; 4; 5; 6 ])
let () = assert (interleave [ 1 ] [ 2; 4; 6 ] = [ 1; 2; 4; 6 ])
let () = assert (interleave [ 1; 3; 5 ] [] = [ 1; 3; 5 ])
