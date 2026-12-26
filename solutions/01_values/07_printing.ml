let () = Printf.printf "The answer is %d\n" 42

(* You can write begin ... end instead of the parentheses. *)
let big_lines = ref 0
let check_size n =
  if n > 100 then (
    print_endline "big!";
    incr big_lines);
  n

let announce name count =
  Printf.printf "%s has %d points\n" name count;
  count + 1

(* Tests. They can't see what you print, so read the output yourself. You should
   see "The answer is 42", then "big!" once, then "Ada has 10 points". *)
let () = assert (check_size 5 = 5)
let () = assert (check_size 500 = 500)
(* [big_lines] is a counter that [incr] adds one to. Topic 13 explains these. *)
let () = assert (!big_lines = 1)
let () = assert (announce "Ada" 10 = 11)
