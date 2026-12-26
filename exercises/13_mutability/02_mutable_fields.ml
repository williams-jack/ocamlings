(* A record field can change if the type says so with [mutable]. You change it
   with [<-]:

     type door = { name : string; mutable is_open : bool }

     let close door = door.is_open <- false

   Other code that has the same record sees the change as well. That is handy, but
   it means that you must be careful to change nothing if a check fails
   halfway. *)

(* TODO: Make this compile by adding one keyword. *)
type account = { owner : string; balance : int }

let deposit account amount = account.balance <- account.balance + amount

(* TODO: Take money from the account and return [Ok ()]. If there isn't enough,
   return [Error "insufficient funds"] and change nothing. *)
let withdraw account amount = failwith "TODO"

(* TODO: Move money from one account to another. If that isn't possible, return
   the error and change neither of them. *)
let transfer ~from ~into amount = failwith "TODO"

(* TODO: Add 10% to the balance of every account that has less than [limit].
   List.iter f list calls [f] for every element, and is made for functions that
   return (). *)
let give_bonus accounts ~limit = failwith "TODO"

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
