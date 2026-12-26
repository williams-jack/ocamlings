(* In a search tree, all values to the left of a node are smaller than the value
   in it, and all values to the right are larger. To find something, you only have
   to look at one side of each node:

           5
          / \
         2   8        4 is smaller than 5, so go left. It is larger than 2, so
          \           go right, and there it is.
           4

   A tree never changes. Adding a value gives you a new tree. *)

type 'a tree =
  | Leaf
  | Node of 'a tree * 'a * 'a tree

(* TODO: Is [x] in the tree? Never look at both sides of a node. *)
let rec mem x tree = failwith "TODO"

(* TODO: Add [x] in the right place. If it is in the tree already, nothing
   changes. *)
let rec insert x tree = failwith "TODO"

(* TODO: Add all the values of a list to an empty tree, starting with the first
   one. *)
let of_list list = failwith "TODO"

(* TODO: List the values from small to large. *)
let rec to_list tree = failwith "TODO"

(* TODO: List only the values from [low] to [high], from small to large. Skip a
   side if nothing on it can be in the range. *)
let rec between low high tree = failwith "TODO"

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
