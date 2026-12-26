(* Fields don't change. [with] makes a copy in which only some fields are
   different:

     type book = { title : string; pages : int; copies : int }

     let sell book = { book with copies = book.copies - 1 }

   The original book stays the same, so any other code that uses it is safe. *)

type player = { name : string; score : int; level : int }

(* TODO: Return a copy of [player] with a higher score. Use [with], and do not
   change the type. *)
let add_points player points = player.score <- player.score + points

(* TODO: A player with 100 points or more goes up one level, and pays 100 points
   for it. This repeats for as long as there are 100 points left: with 250 points
   you go up 2 levels and keep 50. *)
let rec level_up player = failwith "TODO"

(* TODO: Give the points to the player with this name, and level them up if they
   have enough. The other players stay as they are, and in the same order. *)
let rec award name points players = failwith "TODO"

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
