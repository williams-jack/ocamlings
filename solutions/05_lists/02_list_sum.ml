let rec sum list =
  match list with
  | [] -> 0
  | first :: rest -> first + sum rest

let rec length list =
  match list with
  | [] -> 0
  | _ :: rest -> 1 + length rest

(* || doesn't look at its right side if the left side is true, so this stops as
   soon as it finds x. *)
let rec contains x list =
  match list with
  | [] -> false
  | first :: rest -> first = x || contains x rest

(* The first element is a safe default for the rest of the list. *)
let rec largest list ~default =
  match list with
  | [] -> default
  | first :: rest -> max first (largest rest ~default:first)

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
