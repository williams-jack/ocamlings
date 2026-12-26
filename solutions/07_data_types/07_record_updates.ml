type player = { name : string; score : int; level : int }

let add_points player points = { player with score = player.score + points }

let rec level_up player =
  if player.score < 100 then player
  else level_up { player with score = player.score - 100; level = player.level + 1 }

let rec award name points players =
  match players with
  | [] -> []
  | player :: rest ->
      let player =
        if player.name = name then level_up (add_points player points) else player
      in
      player :: award name points rest

(* Tests *)
let before = { name = "Ada"; score = 10; level = 1 }
let after = add_points before 5
let () = assert (after = { name = "Ada"; score = 15; level = 1 })
(* The original must not change. *)
let () = assert (before.score = 10)
let () = assert (level_up before = before)
let () =
  assert (
    level_up { before with score = 100 }
    = { before with score = 0; level = 2 })
let () =
  assert (
    level_up { before with score = 250 }
    = { before with score = 50; level = 3 })
let alan = { name = "Alan"; score = 90; level = 4 }
let () =
  assert (
    award "Alan" 20 [ before; alan ]
    = [ before; { alan with score = 10; level = 5 } ])
let () = assert (award "Bob" 20 [ before; alan ] = [ before; alan ])
let () = assert (award "Ada" 1 [] = [])
