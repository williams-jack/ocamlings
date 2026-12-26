type player = { name : string; score : int }

let descending numbers = List.sort (fun a b -> compare b a) numbers

let by_length words =
  List.sort (fun a b -> compare (String.length a) (String.length b)) words

(* Only the scores change places, because only they go from high to low. *)
let leaderboard players =
  List.sort (fun a b -> compare (b.score, a.name) (a.score, b.name)) players

let top n players =
  leaderboard players
  |> List.filteri (fun i _ -> i < n)
  |> List.map (fun player -> player.name)

let median numbers =
  match List.sort compare numbers with
  | [] -> None
  | sorted -> Some (List.nth sorted ((List.length sorted - 1) / 2))

(* Tests *)
let () = assert (descending [ 2; 3; 1 ] = [ 3; 2; 1 ])
let () = assert (by_length [ "camel"; "ox"; "yak" ] = [ "ox"; "yak"; "camel" ])
let ada = { name = "Ada"; score = 7 }
let bob = { name = "Bob"; score = 9 }
let cleo = { name = "Cleo"; score = 7 }
let () = assert (leaderboard [ cleo; ada; bob ] = [ bob; ada; cleo ])
let () = assert (top 2 [ cleo; ada; bob ] = [ "Bob"; "Ada" ])
let () = assert (top 9 [ cleo; ada ] = [ "Ada"; "Cleo" ])
let () = assert (top 0 [ cleo; ada ] = [])
let () = assert (median [ 9; 1; 5 ] = Some 5)
let () = assert (median [ 9; 1; 5; 3 ] = Some 3)
let () = assert (median [] = None)
