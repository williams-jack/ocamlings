(* An option says in its type that there may be no value:

     type 'a option = None | Some of 'a

   An [int option] is not an int. To get to the number, you have to match on it,
   and that makes you decide what happens when there is none:

     match find_price "tea" with
     | Some price -> "costs " ^ string_of_int price
     | None -> "not for sale" *)

(* TODO: Dividing by zero has no result. Make both branches return an option. *)
let safe_div a b = if b = 0 then None else a / b

(* TODO: Return "no result" for None. *)
let show result =
  match result with
  | Some n -> string_of_int n

(* TODO: Return the last element of a list, if there is one. *)
let rec last list = failwith "TODO"

(* TODO: Return the element at position [i], counting from 0, if there is one. [i]
   can be too large or negative. *)
let rec nth list i = failwith "TODO"

(* TODO: Return the largest element, if there is one. *)
let rec largest list = failwith "TODO"

(* TODO: Add two numbers that may be missing. Without either of them, there is no
   answer. *)
let add a b = failwith "TODO"

(* Tests *)
let () = assert (safe_div 7 2 = Some 3)
let () = assert (show (safe_div 7 2) = "3")
let () = assert (show (safe_div 7 0) = "no result")
let () = assert (last [ 1; 2; 3 ] = Some 3)
let () = assert (last [] = None)
let () = assert (nth [ "a"; "b"; "c" ] 0 = Some "a")
let () = assert (nth [ "a"; "b"; "c" ] 2 = Some "c")
let () = assert (nth [ "a"; "b"; "c" ] 3 = None)
let () = assert (nth [ "a"; "b"; "c" ] (-1) = None)
let () = assert (largest [ -5; -2; -8 ] = Some (-2))
let () = assert (largest [] = None)
let () = assert (add (Some 1) (Some 2) = Some 3)
let () = assert (add (Some 1) None = None && add None (Some 2) = None)
