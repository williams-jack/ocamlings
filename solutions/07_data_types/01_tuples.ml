let swap (a, b) = (b, a)
let min_max x y = if x < y then (x, y) else (y, x)
let divide a b = (a / b, a mod b)

let bounds first rest =
  let rec loop (low, high) list =
    match list with
    | [] -> (low, high)
    | x :: rest -> loop (min low x, max high x) rest
  in
  loop (first, first) rest

(* The recursive call returns a pair, so take it apart before adding to it. *)
let rec unzip pairs =
  match pairs with
  | [] -> ([], [])
  | (a, b) :: rest ->
      let all_a, all_b = unzip rest in
      (a :: all_a, b :: all_b)

(* Tests *)
let () = assert (swap (1, "one") = ("one", 1))
let () = assert (min_max 4 9 = (4, 9))

(* A definition can take a tuple apart. *)
let low, high = min_max 9 4
let () = assert (low = 4 && high = 9)
let () = assert (divide 17 5 = (3, 2))
let () = assert (divide 3 5 = (0, 3))
let () = assert (bounds 5 [ 3; 9; 4 ] = (3, 9))
let () = assert (bounds 5 [] = (5, 5))
let () = assert (bounds (-1) [ -7 ] = (-7, -1))
let () =
  assert (
    unzip [ (1, "a"); (2, "b"); (3, "c") ]
    = ([ 1; 2; 3 ], [ "a"; "b"; "c" ]))
let () = assert (unzip [] = ([], []))
