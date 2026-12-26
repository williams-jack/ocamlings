(* If a function is slow, and you often call it with the same argument, let it
   remember its answers. This is called memoization, and a hash table is a good
   place for the answers.

   The function that you get looks the same from outside, but it has a hidden
   memory: a closure, as in [make_counter]. *)

(* TODO: Return a function that gives the same results as [f], but calls [f] only
   once for each argument. *)
let memoize f = failwith "TODO"

(* TODO: [paths rows columns] counts the ways through a grid, from the top left to
   the bottom right, if you can only go right or down. With one row or one column,
   there is one way. Otherwise, add up the ways for one row less and for one
   column less.

   Without a memory this takes far too long for a large grid. [memoize] won't
   help, because the recursive calls would not go through it. So write a local
   recursive function that looks in a table first, with the pair (rows, columns)
   as the key. *)
let paths rows columns = failwith "TODO"

(* Tests *)
let calls = ref 0
let slow_square n =
  incr calls;
  n * n
let square = memoize slow_square
let () = assert (square 5 = 25 && square 5 = 25 && square 6 = 36)
let () = assert (!calls = 2)
(* Every memoized function has a memory of its own. *)
let length = memoize String.length
let () = assert (length "camel" = 5 && length "" = 0)

let () = assert (paths 1 1 = 1 && paths 1 9 = 1)
let () = assert (paths 2 2 = 2)
let () = assert (paths 3 7 = 28)
(* If this takes longer than a second, the table isn't used for every call. *)
let () = assert (paths 18 18 = 2_333_606_220)
