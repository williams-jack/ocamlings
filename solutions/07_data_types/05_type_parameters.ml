type 'a tree =
  | Leaf
  | Node of 'a tree * 'a * 'a tree

let rec to_list tree =
  match tree with
  | Leaf -> []
  | Node (left, value, right) -> to_list left @ [ value ] @ to_list right

let rec size tree =
  match tree with
  | Leaf -> 0
  | Node (left, _, right) -> size left + 1 + size right

let rec depth tree =
  match tree with
  | Leaf -> 0
  | Node (left, _, right) -> 1 + max (depth left) (depth right)

let rec mirror tree =
  match tree with
  | Leaf -> Leaf
  | Node (left, value, right) -> Node (mirror right, value, mirror left)

(* Its type is ('a -> 'b) -> 'a tree -> 'b tree, just like List.map for lists. *)
let rec map f tree =
  match tree with
  | Leaf -> Leaf
  | Node (left, value, right) -> Node (map f left, f value, map f right)

(* Tests *)
let one_two = Node (Leaf, 1, Node (Leaf, 2, Leaf))

(*     3
      / \
     1   4
      \
       2      *)
let lopsided = Node (one_two, 3, Node (Leaf, 4, Leaf))
let () = assert (to_list one_two = [ 1; 2 ])
let () = assert (to_list (Node (Leaf, "camel", Leaf)) = [ "camel" ])
let () = assert (size Leaf = 0)
let () = assert (size lopsided = 4)
let () = assert (depth Leaf = 0)
let () = assert (depth lopsided = 3)
let () = assert (to_list (mirror lopsided) = [ 4; 3; 2; 1 ])
let () = assert (mirror (mirror lopsided) = lopsided)
let () =
  assert (map string_of_int one_two = Node (Leaf, "1", Node (Leaf, "2", Leaf)))
let () = assert (to_list (map (fun n -> n * 10) lopsided) = [ 10; 20; 30; 40 ])
