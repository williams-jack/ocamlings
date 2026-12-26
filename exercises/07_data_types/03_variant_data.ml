(* A constructor can carry data. The type is written after [of], and a pattern
   gives the data a name:

     type contact =
       | Phone of string
       | Address of string * int

     let label contact =
       match contact with
       | Phone number -> "call " ^ number
       | Address (street, house) -> Printf.sprintf "%s %d" street house *)

(* TODO: Add a Rectangle with a width and a height, to the type and to [area]. *)
type shape =
  | Square of float
  | Circle of float

let area shape =
  match shape with
  | Square side -> side *. side
  | Circle radius -> Float.pi *. radius *. radius

(* TODO: Return the distance around the shape. For a circle, that is 2 times pi
   times the radius. *)
let perimeter shape = failwith "TODO"

(* TODO: Return the same kind of shape, with every length multiplied by
   [factor]. *)
let scale factor shape = failwith "TODO"

(* TODO: Return the smallest rectangle that a shape fits into, as a Rectangle. *)
let frame shape = failwith "TODO"

(* TODO: Add up the areas of all the shapes, with recursion. *)
let rec total_area shapes = failwith "TODO"

(* Tests *)
(* Calculations with floats are rounded, so don't compare their results with =. *)
let close a b = Float.abs (a -. b) < 0.000_001
let () = assert (close (area (Square 3.)) 9.)
let () = assert (close (area (Circle 2.)) (4. *. Float.pi))
let () = assert (close (area (Rectangle (2., 4.))) 8.)
let () = assert (close (perimeter (Square 3.)) 12.)
let () = assert (close (perimeter (Circle 0.5)) Float.pi)
let () = assert (close (perimeter (Rectangle (2., 4.))) 12.)
let () = assert (scale 2. (Circle 1.5) = Circle 3.)
let () = assert (scale 2. (Rectangle (1., 3.)) = Rectangle (2., 6.))
let () = assert (frame (Circle 1.5) = Rectangle (3., 3.))
let () = assert (frame (Rectangle (1., 3.)) = Rectangle (1., 3.))
let () = assert (total_area [] = 0.)
let () =
  assert (close (total_area [ Square 1.; Rectangle (2., 4.); Square 2. ]) 13.)
