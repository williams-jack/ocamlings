let rec increment_all list =
  match list with
  | [] -> []
  | first :: rest -> (first + 1) :: increment_all rest

let rec range low high = if low > high then [] else low :: range (low + 1) high

let rec without x list =
  match list with
  | [] -> []
  | first :: rest -> if first = x then without x rest else first :: without x rest

let rec interleave a b =
  match (a, b) with
  | [], rest | rest, [] -> rest
  | x :: a, y :: b -> x :: y :: interleave a b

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
