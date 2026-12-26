(* The data in a constructor can have the type that you are defining. That gives
   you a tree, and a function on it has a recursive call wherever the type
   mentions itself:

     type rope = Text of string | Join of rope * rope

     let rec length rope =
       match rope with
       | Text text -> String.length text
       | Join (left, right) -> length left + length right *)

type expr =
  | Number of int
  | Negate of expr
  | Add of expr * expr
  | Multiply of expr * expr

(* TODO: Evaluate every kind of expression. Do not use _ as a pattern. *)
let rec eval expr =
  match expr with
  | Number n -> n
  | Add (a, b) -> eval a + eval b

(* TODO: Write an expression as text. Put parentheses around every Add and
   Multiply, and a minus sign in front of what is negated: "(1 + -(2 * 3))". *)
let rec show expr = failwith "TODO"

(* TODO: Count the numbers in an expression. *)
let rec count_numbers expr = failwith "TODO"

(* TODO: Make an expression simpler, everywhere in the tree. Adding 0 changes
   nothing, multiplying by 1 changes nothing, multiplying by 0 gives 0, and
   negating twice changes nothing. Simplify the parts first, and then look at what
   you have. *)
let rec simplify expr = failwith "TODO"

(* Tests *)
(* 1 + -(2 * 3) *)
let sample = Add (Number 1, Negate (Multiply (Number 2, Number 3)))
let () = assert (eval (Add (Number 1, Number 2)) = 3)
let () = assert (eval (Multiply (Number 2, Add (Number 3, Number 4))) = 14)
let () = assert (eval sample = -5)
let () = assert (show (Number 7) = "7")
let () = assert (show sample = "(1 + -(2 * 3))")
let () = assert (count_numbers sample = 3)
let () = assert (simplify sample = sample)
let () = assert (simplify (Add (Number 0, Number 5)) = Number 5)
let () = assert (simplify (Multiply (Number 5, Number 1)) = Number 5)
let () = assert (simplify (Negate (Negate (Number 5))) = Number 5)
(* 0 * (1 + 2) + 5: the left side only becomes 0 once you simplify it. *)
let nested = Add (Multiply (Number 0, Add (Number 1, Number 2)), Number 5)
let () = assert (simplify nested = Number 5)
let () = assert (simplify (Negate (Add (Number 0, Negate (Number 2)))) = Number 2)
