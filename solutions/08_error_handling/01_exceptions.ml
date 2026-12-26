exception Negative of int

let check n = if n < 0 then raise (Negative n) else n

let score name =
  try List.assoc name [ ("Ada", 10); ("Alan", 8) ] with
  | Not_found -> 0

let parse_or default text =
  try int_of_string text with
  | Failure _ -> default

let rec checked_sum numbers =
  match numbers with
  | [] -> 0
  | n :: rest ->
      let n = check n in
      n + checked_sum rest

(* A match with [exception] cases handles only what f raises, and not anything
   that goes wrong in the cases themselves. *)
let report f =
  match f () with
  | n -> Printf.sprintf "result %d" n
  | exception Negative n -> Printf.sprintf "negative %d" n
  | exception Failure message -> "failure: " ^ message

(* Tests *)
let () = assert (check 5 = 5)
let () = assert (check 0 = 0)
(* A [match] can handle exceptions as well as values. *)
let () =
  assert (match check (-5) with _ -> false | exception Negative n -> n = -5)
let () = assert (score "Ada" = 10)
let () = assert (score "Bob" = 0)
let () = assert (parse_or 0 "42" = 42)
let () = assert (parse_or 7 "camel" = 7)
let () = assert (checked_sum [ 1; 2; 3 ] = 6)
let () = assert (checked_sum [] = 0)
let () = assert (report (fun () -> 5) = "result 5")
(* The first negative number is the one that counts. *)
let () = assert (report (fun () -> checked_sum [ 1; -2; -3 ]) = "negative -2")
let () = assert (report (fun () -> failwith "oops") = "failure: oops")
let () =
  assert (
    match report (fun () -> raise Exit) with
    | _ -> false
    | exception Exit -> true)
