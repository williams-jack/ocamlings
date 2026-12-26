(* Here are two functions that are the same, except for what they do with each
   element: *)

let rec double_all list =
  match list with
  | [] -> []
  | first :: rest -> (first * 2) :: double_all rest

let rec lengths list =
  match list with
  | [] -> []
  | first :: rest -> String.length first :: lengths rest

(* When only one part differs, make that part a parameter. If it is something to
   do, then the parameter is a function. Do not use the List module in this
   exercise. *)

(* TODO: Write your own List.map and List.filter. *)
let rec map f list =
  match list with
  | [] -> []
  | first :: rest -> failwith "TODO"

let rec filter keep list =
  match list with
  | [] -> []
  | first :: rest -> failwith "TODO"

(* TODO: Write [double_all] and [lengths] again, now with [map]. *)
let short_double_all list = failwith "TODO"
let short_lengths list = failwith "TODO"

(* TODO: [f] returns an option. Keep only the values inside each Some. *)
let rec filter_map f list = failwith "TODO"

(* TODO: [filter_map] can do the work of both others. Define them with it. *)
let map_again f list = failwith "TODO"
let filter_again keep list = failwith "TODO"

(* Tests *)
let () = assert (map string_of_int [ 1; 2 ] = [ "1"; "2" ])
let () = assert (map string_of_int [] = [])
let () = assert (filter (fun n -> n > 1) [ 1; 2; 3 ] = [ 2; 3 ])
let () = assert (filter (fun n -> n > 5) [ 1; 2; 3 ] = [])
let () = assert (short_double_all [ 1; 2; 3 ] = double_all [ 1; 2; 3 ])
let () = assert (short_lengths [ "a"; "bcd" ] = lengths [ "a"; "bcd" ])
let () = assert (filter_map int_of_string_opt [ "1"; "two"; "3" ] = [ 1; 3 ])
let () = assert (map_again string_of_int [ 1; 2 ] = [ "1"; "2" ])
let () = assert (filter_again (fun n -> n > 1) [ 1; 2; 3 ] = [ 2; 3 ])
