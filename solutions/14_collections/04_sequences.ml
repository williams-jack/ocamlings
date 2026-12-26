let rec doubling n () =
  Seq.Cons (n, doubling (n * 2))

let naturals = Seq.ints 0

let first_evens count =
  naturals |> Seq.filter (fun n -> n mod 2 = 0) |> Seq.take count |> List.of_seq

(* The state holds the next two numbers. *)
let fibonacci = Seq.unfold (fun (a, b) -> Some (a, (b, a + b))) (0, 1)

let digits n =
  Seq.unfold (fun n -> if n = 0 then None else Some (n mod 10, n / 10)) n

(* A filter would never end here: it can't know that no more small squares will
   come. *)
let squares_below limit =
  naturals
  |> Seq.map (fun n -> n * n)
  |> Seq.take_while (fun square -> square < limit)
  |> List.of_seq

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
