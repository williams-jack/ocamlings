(* Opening a module lets you leave out its name. Open it for one expression only,
   and readers can still see where each name comes from:

     let area = let open Circle in pi *. radius *. radius
     let area = Circle.(pi *. radius *. radius)

   With [open Circle] on a line of its own, you open it for the rest of the file.
   Be careful with that: names from the module hide your own names without any
   warning. *)

module Geometry = struct
  let sides = 4
  let square side = side * side
  let rectangle width height = width * height
end

(* TODO: Make this compile. Write the name Geometry only once, and do not open it
   for the whole file. *)
let total_area n = square n + rectangle n 2

(* TODO: Return the area of the walls of a room, without the door. All 4 walls are
   as wide as the room is long, and [height] high. The door is a rectangle. Use
   [let open], and the functions and the number from Geometry. *)
let wall_area ~length ~height ~door_width ~door_height = failwith "TODO"

let sides = 6
let outside = sides
let inside = Geometry.(sides)
let mixed = sides + Geometry.(sides * 10)
let restored = Geometry.(square 2) + sides

(* TODO: Replace each 0 with the number you expect. *)
let expected_outside = 0
let expected_inside = 0
let expected_mixed = 0
let expected_restored = 0

(* Tests *)
let () = assert (total_area 3 = 15)
let () = assert (wall_area ~length:5 ~height:3 ~door_width:1 ~door_height:2 = 58)
let () = assert (outside = expected_outside)
let () = assert (inside = expected_inside)
let () = assert (mixed = expected_mixed)
let () = assert (restored = expected_restored)
