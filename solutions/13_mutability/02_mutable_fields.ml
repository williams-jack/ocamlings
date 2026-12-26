type account = { owner : string; mutable balance : int }

let deposit account amount = account.balance <- account.balance + amount

let withdraw account amount =
  if account.balance < amount then Error "insufficient funds"
  else (
    account.balance <- account.balance - amount;
    Ok ())

(* The deposit can't fail, so it is safe to do that one last. *)
let transfer ~from ~into amount =
  match withdraw from amount with
  | Error reason -> Error reason
  | Ok () ->
      deposit into amount;
      Ok ()

let give_bonus accounts ~limit =
  List.iter
    (fun account ->
      if account.balance < limit then deposit account (account.balance / 10))
    accounts

(* Tests *)
let ada = { owner = "Ada"; balance = 10 }
let alan = { owner = "Alan"; balance = 200 }
let () = deposit ada 5
let () = assert (ada.balance = 15)
let () = assert (withdraw ada 15 = Ok ())
let () = assert (ada.balance = 0)
let () = assert (withdraw ada 1 = Error "insufficient funds")
let () = assert (ada.balance = 0)
let () = assert (transfer ~from:alan ~into:ada 50 = Ok ())
let () = assert (ada.balance = 50 && alan.balance = 150)
let () = assert (transfer ~from:ada ~into:alan 51 = Error "insufficient funds")
let () = assert (ada.balance = 50 && alan.balance = 150)
let () = give_bonus [ ada; alan ] ~limit:100
let () = assert (ada.balance = 55 && alan.balance = 150)
