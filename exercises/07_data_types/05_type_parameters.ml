(* ['a list] is a list of any one type. Your own types can have such a parameter
   too. It goes in front of the name:

     type 'a pair = Pair of 'a * 'a

   [Pair (1, 2)] is an [int pair] and [Pair ("a", "b")] is a [string pair]. A
   function that never looks at the values inside works for all of them. *)

(* TODO: Let a tree hold values of any type. Change only the type. *)
type tree =
  | Leaf
  | Node of tree * int * tree

let rec to_list tree =
  match tree with
  | Leaf -> []
  | Node (left, value, right) -> to_list left @ [ value ] @ to_list right

(* TODO: Count the values in a tree. *)
let rec size tree = failwith "TODO"

(* TODO: Return the number of nodes on the longest way down from the top. A Leaf
   has depth 0. *)
let rec depth tree = failwith "TODO"

(* TODO: Swap left and right everywhere in the tree. *)
let rec mirror tree = failwith "TODO"

(* TODO: Apply [f] to every value, and keep the shape of the tree. The result can
   hold another type than the original. *)
let rec map f tree = failwith "TODO"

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
