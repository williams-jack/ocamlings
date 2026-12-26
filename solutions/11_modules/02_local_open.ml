module Geometry = struct
  let sides = 4
  let square side = side * side
  let rectangle width height = width * height
end

let total_area n = Geometry.(square n + rectangle n 2)

let wall_area ~length ~height ~door_width ~door_height =
  let open Geometry in
  (sides * rectangle length height) - rectangle door_width door_height

let sides = 6
let outside = sides
let inside = Geometry.(sides)
let mixed = sides + Geometry.(sides * 10)
let restored = Geometry.(square 2) + sides

(* [sides] only means Geometry.sides between the parentheses. *)
let expected_outside = 6
let expected_inside = 4
let expected_mixed = 46
let expected_restored = 10

(* Tests *)
let () = assert (total_area 3 = 15)
let () = assert (wall_area ~length:5 ~height:3 ~door_width:1 ~door_height:2 = 58)
let () = assert (outside = expected_outside)
let () = assert (inside = expected_inside)
let () = assert (mixed = expected_mixed)
let () = assert (restored = expected_restored)
