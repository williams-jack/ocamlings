(* The result of a fold can be anything, including a list or a list of pairs. That
   makes folds useful for building things, and not only for adding things up. Look
   at the last thing you added by matching on the result so far:

     let squeeze list =
       List.fold_left
         (fun kept x ->
           match kept with
           | last :: _ when last = x -> kept
           | _ -> x :: kept)
         [] list
       |> List.rev

   New elements go to the front, so many folds end with List.rev. *)

(* TODO: Return the running totals: [1; 2; 3] gives [1; 3; 6]. *)
let running_totals numbers = failwith "TODO"

(* TODO: Compress a list by counting equal neighbours: ["a"; "a"; "b"; "a"] gives
   [("a", 2); ("b", 1); ("a", 1)]. *)
let encode list = failwith "TODO"

(* TODO: Undo [encode]. List.init n f makes the list [f 0; f 1; ...] with [n]
   elements. *)
let decode pairs = failwith "TODO"

(* TODO: Group the elements by the result of [key]. Return a list of pairs, each
   with a key and its elements. The keys are in the order in which they first come
   up, and so are the elements in each group. List.assoc_opt and List.remove_assoc
   work on such lists of pairs, but maybe you don't need them. *)
let group_by key list = failwith "TODO"

(* Tests *)
let () = assert (running_totals [ 1; 2; 3 ] = [ 1; 3; 6 ])
let () = assert (running_totals [] = [])
let () = assert (encode [ "a"; "a"; "b"; "a" ] = [ ("a", 2); ("b", 1); ("a", 1) ])
let () = assert (encode [] = [])
let () = assert (decode [ ("a", 2); ("b", 1) ] = [ "a"; "a"; "b" ])
let () = assert (decode [ ("a", 0) ] = [])
let numbers = [ 1; 1; 1; 5; 5; 1; 7 ]
let () = assert (decode (encode numbers) = numbers)
let () =
  assert (
    group_by String.length [ "ox"; "yak"; "ant"; "cow"; "pi" ]
    = [ (2, [ "ox"; "pi" ]); (3, [ "yak"; "ant"; "cow" ]) ])
let () =
  assert (
    group_by (fun n -> n mod 2 = 0) [ 3; 2; 5 ]
    = [ (false, [ 3; 5 ]); (true, [ 2 ]) ])
let () = assert (group_by String.length [] = [])
