(* You are writing the books of a small bank. It reads commands such as "deposit
   ada 50" and works out what everybody has in the end. Every step can fail, and
   the types below say how.

   Work from top to bottom. You can use the List, Option and Result modules. *)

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

(* TODO 1: Turn a line into a transaction. These are the commands:

     deposit ada 50        withdraw ada 20        transfer ada alan 30

   The words are separated by one space. An amount must be a number above 0.
   Anything else is a Bad_command. *)
let parse line = failwith "TODO"

(* TODO 2: Add [amount] to the balance of one owner, and return all the accounts
   in the same order. The amount can be negative. The owner can be unknown, and a
   balance must not go below 0. *)
let change owner amount accounts = failwith "TODO"

(* TODO 3: Carry out a transaction. For a transfer, take the money first and then
   pay it out. If one half of it fails, the whole transfer fails. *)
let apply accounts transaction = failwith "TODO"

(* TODO 4: Parse and apply all the lines in order. Stop at the first error,
   whether it comes from [parse] or from [apply]. Use a fold. *)
let run accounts lines = failwith "TODO"

(* TODO 5: Return one line for each account that isn't empty, such as "ada: 50".
   The highest balance comes first, and equal balances are in alphabetical
   order. *)
let report accounts = failwith "TODO"

(* TODO 6: Describe an error: "bad command: pay ada", "unknown owner: bob" or
   "insufficient funds: ada". *)
let describe error = failwith "TODO"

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
