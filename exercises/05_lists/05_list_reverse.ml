(* Adding to the front of a list with [::] is fast. Adding to the end with [@]
   copies the whole list, so doing that in a loop is slow. The usual answer is a
   tail call that collects its results at the front. They come out in reverse, and
   you turn them around once at the end.

   Do not use [@] or the List module here. The tests use long lists and a small
   stack, so every function needs tail calls. *)

let () = Gc.set { (Gc.get ()) with stack_limit = 100_000 }

(* TODO: Reverse a list. Finish [loop]. *)
let reverse list =
  let rec loop reversed remaining =
    match remaining with
    | [] -> reversed
    | first :: rest -> failwith "TODO"
  in
  loop [] list

(* TODO: List the numbers from 1 to [n]. You can do this without [reverse]. *)
let one_to n = failwith "TODO"

(* TODO: Return the first [n] elements, or the whole list if it has fewer. If [n]
   is 0 or less, the result is empty. *)
let take n list = failwith "TODO"

(* TODO: Does the list read the same forwards and backwards? *)
let is_palindrome list = failwith "TODO"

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
