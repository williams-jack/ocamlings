type account = { owner : string; balance : int }

type transaction =
  | Deposit of string * int
  | Withdraw of string * int
  | Transfer of string * string * int (* from, to, amount *)

type error =
  | Bad_command of string (* the whole line *)
  | Unknown_owner of string
  | Insufficient_funds of string (* the owner *)

let ( let* ) = Result.bind

let parse line =
  let amount text =
    match int_of_string_opt text with
    | Some n when n > 0 -> Ok n
    | _ -> Error (Bad_command line)
  in
  match String.split_on_char ' ' line with
  | [ "deposit"; owner; text ] ->
      let* n = amount text in
      Ok (Deposit (owner, n))
  | [ "withdraw"; owner; text ] ->
      let* n = amount text in
      Ok (Withdraw (owner, n))
  | [ "transfer"; from; into; text ] ->
      let* n = amount text in
      Ok (Transfer (from, into, n))
  | _ -> Error (Bad_command line)

let change owner amount accounts =
  match List.find_opt (fun account -> account.owner = owner) accounts with
  | None -> Error (Unknown_owner owner)
  | Some account when account.balance + amount < 0 ->
      Error (Insufficient_funds owner)
  | Some _ ->
      Ok
        (List.map
           (fun account ->
             if account.owner = owner then
               { account with balance = account.balance + amount }
             else account)
           accounts)

(* Nothing has to be undone when the second half of a transfer fails: the accounts
   never changed, and the new list is simply not used. *)
let apply accounts transaction =
  match transaction with
  | Deposit (owner, amount) -> change owner amount accounts
  | Withdraw (owner, amount) -> change owner (-amount) accounts
  | Transfer (from, into, amount) ->
      let* accounts = change from (-amount) accounts in
      change into amount accounts

let run accounts lines =
  List.fold_left
    (fun result line ->
      let* accounts = result in
      let* transaction = parse line in
      apply accounts transaction)
    (Ok accounts) lines

let report accounts =
  accounts
  |> List.filter (fun account -> account.balance > 0)
  |> List.sort (fun a b -> compare (b.balance, a.owner) (a.balance, b.owner))
  |> List.map (fun account -> Printf.sprintf "%s: %d" account.owner account.balance)

let describe error =
  match error with
  | Bad_command line -> "bad command: " ^ line
  | Unknown_owner owner -> "unknown owner: " ^ owner
  | Insufficient_funds owner -> "insufficient funds: " ^ owner

(* Tests *)
let () = assert (parse "deposit ada 50" = Ok (Deposit ("ada", 50)))
let () = assert (parse "withdraw ada 20" = Ok (Withdraw ("ada", 20)))
let () = assert (parse "transfer ada alan 30" = Ok (Transfer ("ada", "alan", 30)))
let () = assert (parse "deposit ada" = Error (Bad_command "deposit ada"))
let () =
  assert (parse "deposit ada lots" = Error (Bad_command "deposit ada lots"))
let () = assert (parse "deposit ada -5" = Error (Bad_command "deposit ada -5"))
let () = assert (parse "withdraw ada 0" = Error (Bad_command "withdraw ada 0"))
let () = assert (parse "" = Error (Bad_command ""))

let ada = { owner = "ada"; balance = 10 }
let alan = { owner = "alan"; balance = 5 }
let bank = [ ada; alan ]
let () = assert (change "alan" 1 bank = Ok [ ada; { alan with balance = 6 } ])
let () = assert (change "ada" (-10) bank = Ok [ { ada with balance = 0 }; alan ])
let () = assert (change "ada" (-11) bank = Error (Insufficient_funds "ada"))
let () = assert (change "bob" 1 bank = Error (Unknown_owner "bob"))

let () =
  assert (
    apply bank (Withdraw ("ada", 3))
    = Ok [ { ada with balance = 7 }; alan ])
let () =
  assert (
    apply bank (Transfer ("ada", "alan", 4))
    = Ok [ { ada with balance = 6 }; { alan with balance = 9 } ])
let () =
  assert (apply bank (Transfer ("ada", "bob", 4)) = Error (Unknown_owner "bob"))
let () =
  assert (
    apply bank (Transfer ("ada", "bob", 99))
    = Error (Insufficient_funds "ada"))

let () = assert (run bank [] = Ok bank)
let () =
  assert (
    run bank [ "deposit ada 5"; "transfer ada alan 15" ]
    = Ok [ { ada with balance = 0 }; { alan with balance = 20 } ])
(* The deposit comes too late to help. *)
let () =
  assert (
    run bank [ "withdraw ada 12"; "deposit ada 5" ]
    = Error (Insufficient_funds "ada"))
(* Only the first error counts. *)
let () =
  assert (run bank [ "deposit bob 1"; "oops" ] = Error (Unknown_owner "bob"))
let () =
  assert (run bank [ "oops"; "deposit bob 1" ] = Error (Bad_command "oops"))

let () = assert (report bank = [ "ada: 10"; "alan: 5" ])
let bob = { owner = "bob"; balance = 10 }
let zoe = { owner = "zoe"; balance = 0 }
let () =
  assert (report [ zoe; alan; bob; ada ] = [ "ada: 10"; "bob: 10"; "alan: 5" ])
let () = assert (describe (Bad_command "pay ada") = "bad command: pay ada")
let () = assert (describe (Unknown_owner "bob") = "unknown owner: bob")
let () = assert (describe (Insufficient_funds "ada") = "insufficient funds: ada")
