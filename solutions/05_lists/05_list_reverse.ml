let () = Gc.set { (Gc.get ()) with stack_limit = 100_000 }

let reverse list =
  let rec loop reversed remaining =
    match remaining with
    | [] -> reversed
    | first :: rest -> loop (first :: reversed) rest
  in
  loop [] list

(* Counting down puts the numbers in the right order straight away. *)
let one_to n =
  let rec loop list n = if n <= 0 then list else loop (n :: list) (n - 1) in
  loop [] n

let take n list =
  let rec loop taken n list =
    match list with
    | first :: rest when n > 0 -> loop (first :: taken) (n - 1) rest
    | _ -> reverse taken
  in
  loop [] n list

let is_palindrome list = list = reverse list

(* Tests *)
let () = assert (reverse [] = [])
let () = assert (reverse [ 1; 2; 3 ] = [ 3; 2; 1 ])
let () = assert (one_to 4 = [ 1; 2; 3; 4 ])
let () = assert (one_to 0 = [])
let () = assert (take 2 [ "a"; "b"; "c" ] = [ "a"; "b" ])
let () = assert (take 5 [ "a"; "b" ] = [ "a"; "b" ])
let () = assert (take 0 [ "a" ] = [] && take (-1) [ "a" ] = [])
let () = assert (is_palindrome [ 1; 2; 1 ])
let () = assert (is_palindrome [ 1; 2; 2; 1 ] && is_palindrome [])
let () = assert (not (is_palindrome [ 1; 2; 3 ]))
let long = one_to 200_000
let () = assert (take 200_000 (reverse (reverse long)) = long)
