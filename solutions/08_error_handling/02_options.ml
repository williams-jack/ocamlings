let safe_div a b = if b = 0 then None else Some (a / b)

let show result =
  match result with
  | Some n -> string_of_int n
  | None -> "no result"

let rec last list =
  match list with
  | [] -> None
  | [ x ] -> Some x
  | _ :: rest -> last rest

(* A negative i only gets smaller, so it runs into the end of the list. *)
let rec nth list i =
  match list with
  | [] -> None
  | x :: rest -> if i = 0 then Some x else nth rest (i - 1)

let rec largest list =
  match list with
  | [] -> None
  | x :: rest -> (
      match largest rest with
      | None -> Some x
      | Some y -> Some (max x y))

let add a b =
  match (a, b) with
  | Some a, Some b -> Some (a + b)
  | _ -> None

(* Tests *)
let () = assert (safe_div 7 2 = Some 3)
let () = assert (show (safe_div 7 2) = "3")
let () = assert (show (safe_div 7 0) = "no result")
let () = assert (last [ 1; 2; 3 ] = Some 3)
let () = assert (last [] = None)
let () = assert (nth [ "a"; "b"; "c" ] 0 = Some "a")
let () = assert (nth [ "a"; "b"; "c" ] 2 = Some "c")
let () = assert (nth [ "a"; "b"; "c" ] 3 = None)
let () = assert (nth [ "a"; "b"; "c" ] (-1) = None)
let () = assert (largest [ -5; -2; -8 ] = Some (-2))
let () = assert (largest [] = None)
let () = assert (add (Some 1) (Some 2) = Some 3)
let () = assert (add (Some 1) None = None && add None (Some 2) = None)
