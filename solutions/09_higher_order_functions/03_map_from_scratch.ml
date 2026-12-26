let rec double_all list =
  match list with
  | [] -> []
  | first :: rest -> (first * 2) :: double_all rest

let rec lengths list =
  match list with
  | [] -> []
  | first :: rest -> String.length first :: lengths rest

let rec map f list =
  match list with
  | [] -> []
  | first :: rest -> f first :: map f rest

let rec filter keep list =
  match list with
  | [] -> []
  | first :: rest ->
      if keep first then first :: filter keep rest else filter keep rest

let short_double_all list = map (fun n -> n * 2) list
let short_lengths list = map String.length list

let rec filter_map f list =
  match list with
  | [] -> []
  | first :: rest -> (
      match f first with
      | Some value -> value :: filter_map f rest
      | None -> filter_map f rest)

(* None drops an element and Some can hold a new value, so both other functions
   are special cases of this one. *)
let map_again f list = filter_map (fun x -> Some (f x)) list

let filter_again keep list =
  filter_map (fun x -> if keep x then Some x else None) list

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
