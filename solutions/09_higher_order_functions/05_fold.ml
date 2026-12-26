let product list = List.fold_left ( * ) 1 list

let longest words =
  List.fold_left (fun best word -> max best (String.length word)) 0 words

let count_if test list =
  List.fold_left (fun n x -> if test x then n + 1 else n) 0 list

let reverse list = List.fold_left (fun reversed x -> x :: reversed) [] list

let largest list =
  let larger best x =
    match best with
    | None -> Some x
    | Some y -> Some (max x y)
  in
  List.fold_left larger None list

(* The accumulator can be a tuple, and you can take it apart in the parameter. *)
let average list =
  let sum, count =
    List.fold_left (fun (sum, n) x -> (sum +. x, n + 1)) (0., 0) list
  in
  if count = 0 then None else Some (sum /. float_of_int count)

(* fold_right starts at the end, so putting each element in front keeps the
   order. *)
let map f list = List.fold_right (fun x rest -> f x :: rest) list []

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
