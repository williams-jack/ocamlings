type 'a tree =
  | Leaf
  | Node of 'a tree * 'a * 'a tree

let rec mem x tree =
  match tree with
  | Leaf -> false
  | Node (left, value, right) ->
      if x = value then true
      else if x < value then mem x left
      else mem x right

let rec insert x tree =
  match tree with
  | Leaf -> Node (Leaf, x, Leaf)
  | Node (left, value, right) ->
      if x = value then tree
      else if x < value then Node (insert x left, value, right)
      else Node (left, value, insert x right)

let of_list list =
  let rec loop tree list =
    match list with
    | [] -> tree
    | first :: rest -> loop (insert first tree) rest
  in
  loop Leaf list

let rec to_list tree =
  match tree with
  | Leaf -> []
  | Node (left, value, right) -> to_list left @ [ value ] @ to_list right

let rec between low high tree =
  match tree with
  | Leaf -> []
  | Node (left, value, right) ->
      let smaller = if low < value then between low high left else [] in
      let larger = if value < high then between low high right else [] in
      let here = if low <= value && value <= high then [ value ] else [] in
      smaller @ here @ larger

(* Tests *)
let tree = of_list [ 5; 2; 8; 4 ]
let () = assert (of_list [] = Leaf)
let () =
  assert (
    tree = Node (Node (Leaf, 2, Node (Leaf, 4, Leaf)), 5, Node (Leaf, 8, Leaf)))
let () = assert (mem 4 tree && mem 5 tree && mem 8 tree)
let () = assert (not (mem 3 tree) && not (mem 1 Leaf))
let () = assert (insert 4 tree = tree)
let () = assert (to_list (insert 6 tree) = [ 2; 4; 5; 6; 8 ])
let () = assert (to_list tree = [ 2; 4; 5; 8 ])
let () =
  assert (
    to_list (of_list [ "camel"; "ant"; "bee"; "ant" ])
    = [ "ant"; "bee"; "camel" ])
let () = assert (between 4 5 tree = [ 4; 5 ])
let () = assert (between 3 100 tree = [ 4; 5; 8 ])
let () = assert (between 6 7 tree = [])
