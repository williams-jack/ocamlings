(* [(a, b)] is a pair: two values in one. Matching on a pair looks at both values
   at the same time, and [_] skips the half that you don't care about:

     match (is_raining, is_cold) with
     | true, true -> "stay in"
     | true, false -> "umbrella"
     | false, _ -> "go out"

   Topic 07 says more about pairs. *)

(* TODO: Multiples of both 3 and 5 should give "FizzBuzz". Add one case, and do
   not use [if] or [when]. *)
let fizzbuzz n =
  match (n mod 3, n mod 5) with
  | 0, _ -> "Fizz"
  | _, 0 -> "Buzz"
  | _ -> string_of_int n

(* TODO: Is this one of the three moves "rock", "paper" and "scissors"? *)
let is_move text = failwith "TODO"

(* TODO: Return "first" or "second" for the player who wins, or "draw" if both
   chose the same move. Rock beats scissors, scissors beat paper, and paper beats
   rock. Return "invalid" if either text is not a move. Match on the pair
   [(a, b)]. *)
let play a b = failwith "TODO"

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
