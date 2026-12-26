type point = { x : int; y : int }
type rectangle = { corner : point; opposite : point }

let point = { x = 3; y = -4 }
let steps_from_origin { x; y } = abs x + abs y
let move dx dy { x; y } = { x = x + dx; y = y + dy }
let steps_between a b = abs (a.x - b.x) + abs (a.y - b.y)

let area { corner; opposite } =
  abs (corner.x - opposite.x) * abs (corner.y - opposite.y)

let contains { corner; opposite } { x; y } =
  let between a b n = min a b <= n && n <= max a b in
  between corner.x opposite.x x && between corner.y opposite.y y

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
