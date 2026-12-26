module Stack : sig
  type 'a t

  val empty : 'a t
  val push : 'a -> 'a t -> 'a t

  (* The top element, if there is one. *)
  val peek : 'a t -> 'a option

  (* The top element and the stack without it, if there is one. *)
  val pop : 'a t -> ('a * 'a t) option

  val size : 'a t -> int

  (* The first element of the list ends up at the bottom. *)
  val of_list : 'a list -> 'a t
end = struct
  type 'a t = 'a list

  let empty = []
  let push x stack = x :: stack
  let peek stack = match stack with [] -> None | x :: _ -> Some x
  let pop stack = match stack with [] -> None | x :: rest -> Some (x, rest)
  let size = List.length
  let of_list list = List.rev list
end

let closing c =
  match c with
  | '(' -> Some ')'
  | '[' -> Some ']'
  | '{' -> Some '}'
  | _ -> None

(* The stack holds the closing brackets that are still to come, so checking one is
   a simple comparison. *)
let balanced text =
  let rec check i expected =
    if i = String.length text then Stack.size expected = 0
    else
      match (text.[i], closing text.[i]) with
      | _, Some bracket -> check (i + 1) (Stack.push bracket expected)
      | ((')' | ']' | '}') as bracket), None -> (
          match Stack.pop expected with
          | Some (top, rest) when top = bracket -> check (i + 1) rest
          | _ -> false)
      | _ -> check (i + 1) expected
  in
  check 0 Stack.empty

(* Tests *)
let stack = Stack.(empty |> push 1 |> push 2)
let () = assert (Stack.peek stack = Some 2)
let () = assert (Stack.size stack = 2)
let () = assert (Stack.size Stack.empty = 0)
let () = assert (Stack.pop Stack.empty = None)
let () =
  match Stack.pop stack with
  | None -> assert false
  | Some (top, rest) ->
      assert (top = 2);
      assert (Stack.peek rest = Some 1);
      (* A stack never changes: [pop] returns a new one. *)
      assert (Stack.size stack = 2)
let () = assert (Stack.peek (Stack.of_list [ "a"; "b"; "c" ]) = Some "c")
let () = assert (closing '(' = Some ')' && closing 'x' = None)
let () = assert (balanced "")
let () = assert (balanced "f(a[1], { b })")
let () = assert (balanced "([]{()})")
let () = assert (not (balanced "(]"))
let () = assert (not (balanced "([)]"))
let () = assert (not (balanced "(("))
let () = assert (not (balanced ")("))
