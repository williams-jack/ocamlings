(* A record has named fields:

     type book = { title : string; pages : int }

     let short = { title = "Emma"; pages = 474 }
     let pages = short.pages
     let describe { title; pages } = Printf.sprintf "%s (%d)" title pages

   The pattern [{ title; pages }] gives you both fields as names. A record can
   also hold other records: read those with [a.b.c]. *)

type point = { x : int; y : int }
type rectangle = { corner : point; opposite : point }

(* TODO: Make the point (3, -4). *)
let point = { x = 3 }

(* TODO: Make this compile. Change only the pattern in the parameter. *)
let steps_from_origin { x } = abs x + abs y

(* TODO: Return the point that is [dx] further to the right and [dy] further
   up. *)
let move dx dy point = failwith "TODO"

(* TODO: Return the number of steps between two points, if you can only walk along
   the x axis and the y axis. *)
let steps_between a b = failwith "TODO"

(* TODO: Return the area of a rectangle, from two opposite corners. The corners
   can come in any order, but the area is never negative. *)
let area rectangle = failwith "TODO"

(* TODO: Is the point inside the rectangle? A point on the edge counts as
   inside. *)
let contains rectangle point = failwith "TODO"

(* Tests *)
let () = assert (point.x = 3 && point.y = -4)
let () = assert (steps_from_origin point = 7)
let () = assert (move 1 2 point = { x = 4; y = -2 })
let () = assert (steps_between point point = 0)
let () = assert (steps_between { x = 1; y = 5 } { x = 4; y = 1 } = 7)
let rectangle = { corner = { x = 4; y = 0 }; opposite = { x = 1; y = 2 } }
let () = assert (area rectangle = 6)
let () = assert (area { corner = point; opposite = point } = 0)
let () = assert (contains rectangle { x = 2; y = 1 })
let () = assert (contains rectangle { x = 1; y = 2 })
let () = assert (not (contains rectangle { x = 0; y = 1 }))
let () = assert (not (contains rectangle { x = 2; y = 3 }))
