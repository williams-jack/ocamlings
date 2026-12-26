let running_totals numbers =
  let add totals n =
    match totals with
    | [] -> [ n ]
    | last :: _ -> (last + n) :: totals
  in
  List.rev (List.fold_left add [] numbers)

let encode list =
  let add pairs x =
    match pairs with
    | (y, count) :: rest when x = y -> (y, count + 1) :: rest
    | _ -> (x, 1) :: pairs
  in
  List.rev (List.fold_left add [] list)

let decode pairs =
  List.concat_map (fun (x, count) -> List.init count (fun _ -> x)) pairs

(* This goes through all the groups for each element. For long lists, use a map:
   see topic 14. *)
let group_by key list =
  let add groups x =
    let k = key x in
    if List.mem_assoc k groups then
      List.map
        (fun (k', group) -> (k', if k' = k then x :: group else group))
        groups
    else (k, [ x ]) :: groups
  in
  List.fold_left add [] list
  |> List.rev_map (fun (k, group) -> (k, List.rev group))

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
