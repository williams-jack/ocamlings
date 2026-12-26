type expr =
  | Number of int
  | Negate of expr
  | Add of expr * expr
  | Multiply of expr * expr

let rec eval expr =
  match expr with
  | Number n -> n
  | Negate a -> -eval a
  | Add (a, b) -> eval a + eval b
  | Multiply (a, b) -> eval a * eval b

let rec show expr =
  match expr with
  | Number n -> string_of_int n
  | Negate a -> "-" ^ show a
  | Add (a, b) -> Printf.sprintf "(%s + %s)" (show a) (show b)
  | Multiply (a, b) -> Printf.sprintf "(%s * %s)" (show a) (show b)

let rec count_numbers expr =
  match expr with
  | Number _ -> 1
  | Negate a -> count_numbers a
  | Add (a, b) | Multiply (a, b) -> count_numbers a + count_numbers b

(* The inner matches look at parts that are simple already. That way 0 * (1 + 2) +
   5 becomes 0 + 5, and then 5. *)
let rec simplify expr =
  match expr with
  | Number n -> Number n
  | Negate a -> (
      match simplify a with
      | Negate inner -> inner
      | a -> Negate a)
  | Add (a, b) -> (
      match (simplify a, simplify b) with
      | Number 0, other | other, Number 0 -> other
      | a, b -> Add (a, b))
  | Multiply (a, b) -> (
      match (simplify a, simplify b) with
      | Number 0, _ | _, Number 0 -> Number 0
      | Number 1, other | other, Number 1 -> other
      | a, b -> Multiply (a, b))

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
