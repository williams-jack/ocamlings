let fizzbuzz n =
  match (n mod 3, n mod 5) with
  | 0, 0 -> "FizzBuzz"
  | 0, _ -> "Fizz"
  | _, 0 -> "Buzz"
  | _ -> string_of_int n

let is_move text =
  match text with
  | "rock" | "paper" | "scissors" -> true
  | _ -> false

(* With invalid moves and draws out of the way, listing the three wins of the
   first player is enough. *)
let play a b =
  match (a, b) with
  | _ when not (is_move a && is_move b) -> "invalid"
  | _ when a = b -> "draw"
  | "rock", "scissors" | "scissors", "paper" | "paper", "rock" -> "first"
  | _ -> "second"

(* Tests *)
let () = assert (fizzbuzz 9 = "Fizz")
let () = assert (fizzbuzz 10 = "Buzz")
let () = assert (fizzbuzz 15 = "FizzBuzz")
let () = assert (fizzbuzz 7 = "7")
let () = assert (is_move "paper" && not (is_move "lizard"))
let () = assert (play "rock" "scissors" = "first")
let () = assert (play "scissors" "paper" = "first")
let () = assert (play "paper" "rock" = "first")
let () = assert (play "scissors" "rock" = "second")
let () = assert (play "paper" "scissors" = "second")
let () = assert (play "rock" "paper" = "second")
let () = assert (play "rock" "rock" = "draw")
let () = assert (play "rock" "lizard" = "invalid")
(* The same text twice is not a draw if it isn't a move. *)
let () = assert (play "lizard" "lizard" = "invalid")
