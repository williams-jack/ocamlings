(* A stack is a pile: you can only add something on top, and take the top one off.
   This time you get only the signature. It has a type with a parameter, and
   nobody outside can see how you store the elements, so that choice is yours.

   Text editors use a stack to check brackets: put each opening bracket on it, and
   take one off for every closing bracket. *)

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
  (* TODO: Write the module. *)
  type 'a t = Todo
end

(* TODO: Return the closing bracket that belongs to an opening one, or None for
   any other character. The pairs are (), [] and {}. *)
let closing c = failwith "TODO"

(* TODO: Is every bracket in the text closed by the right one, in the right order?
   Ignore all other characters. *)
let balanced text = failwith "TODO"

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
