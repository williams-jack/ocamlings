type shape =
  | Square of float
  | Circle of float
  | Rectangle of float * float

let area shape =
  match shape with
  | Square side -> side *. side
  | Circle radius -> Float.pi *. radius *. radius
  | Rectangle (width, height) -> width *. height

let perimeter shape =
  match shape with
  | Square side -> 4. *. side
  | Circle radius -> 2. *. Float.pi *. radius
  | Rectangle (width, height) -> 2. *. (width +. height)

let scale factor shape =
  match shape with
  | Square side -> Square (factor *. side)
  | Circle radius -> Circle (factor *. radius)
  | Rectangle (width, height) -> Rectangle (factor *. width, factor *. height)

(* [as] keeps the whole value, so there is no need to build the rectangle
   again. *)
let frame shape =
  match shape with
  | Square side -> Rectangle (side, side)
  | Circle radius -> Rectangle (2. *. radius, 2. *. radius)
  | Rectangle _ as rectangle -> rectangle

let rec total_area shapes =
  match shapes with
  | [] -> 0.
  | shape :: rest -> area shape +. total_area rest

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
