(* A sequence works out its elements one by one, only when somebody asks for them.
   So it can go on forever, as long as you take only a part of it:

     Seq.ints 5                                    is 5, 6, 7 and so on
     Seq.ints 5 |> Seq.take 2 |> List.of_seq       is [5; 6]

   [Seq.unfold f state] makes one step by step. [f state] returns
   [Some (element, next_state)], or None to end the sequence.

   Seq has [map], [filter], [take], [take_while] and [drop] too. A sequence is a
   function that takes () and returns [Seq.Nil] or [Seq.Cons (element,
   sequence)]. *)

(* TODO: Double the number at every step. Change only the last line. *)
let rec doubling n () =
  Seq.Cons (n, doubling n)

let naturals = Seq.ints 0

(* TODO: Return a list of the first [count] even numbers. Use [naturals] and the
   Seq module. *)
let first_evens count = failwith "TODO"

(* TODO: In the Fibonacci numbers 0, 1, 1, 2, 3, 5, ... each number is the sum of
   the two before it. Define the endless sequence with Seq.unfold. *)
let fibonacci = Seq.empty

(* TODO: Return the digits of a number that is above 0, from right to left: 123
   gives 3, 2, 1. Use Seq.unfold, and end the sequence when there are no digits
   left. *)
let digits n = failwith "TODO"

(* TODO: Return a list of all the square numbers below [limit], from 0 on. *)
let squares_below limit = failwith "TODO"

(* Tests *)
let () = assert (List.of_seq (Seq.take 4 (doubling 1)) = [ 1; 2; 4; 8 ])
let () = assert (first_evens 3 = [ 0; 2; 4 ])
let () = assert (List.of_seq (Seq.take 8 fibonacci) = [ 0; 1; 1; 2; 3; 5; 8; 13 ])
let () =
  assert (List.of_seq (Seq.take 1 (Seq.drop 50 fibonacci)) = [ 12_586_269_025 ])
let () = assert (List.of_seq (digits 123) = [ 3; 2; 1 ])
let () = assert (Seq.fold_left ( + ) 0 (digits 9_999) = 36)
let () = assert (squares_below 30 = [ 0; 1; 4; 9; 16; 25 ])
let () = assert (squares_below 0 = [])
