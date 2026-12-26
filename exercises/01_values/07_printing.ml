(* [print_endline] prints a string. It has no useful result, so it returns [()],
   the only value of the type [unit]. Use [;] to do one thing after another. The
   value of [a; b] is the value of [b]:

     let log_and_double n =
       print_endline "doubling";
       n * 2

   [Printf.printf] is like [Printf.sprintf], but it prints. A \n ends the line. *)

(* TODO: Make this compile, so that it prints: The answer is 42
   Use Printf.printf. *)
let () = print_endline "The answer is " 42

(* TODO: This should print "big!" only for numbers above 100, and return the
   number in every case. The indentation is misleading: [if] ends at the first
   [;], so the last two lines always run. Print both lines only for big numbers,
   by adding parentheses around the part that belongs to the [if]. *)
let big_lines = ref 0
let check_size n =
  if n > 100 then
    print_endline "big!";
    incr big_lines;
  n

(* TODO: Print "<name> has <count> points" on one line, then return [count] plus
   one. *)
let announce name count = failwith "TODO"

(* Tests. They can't see what you print, so read the output yourself. You should
   see "The answer is 42", then "big!" once, then "Ada has 10 points". *)
let () = assert (check_size 5 = 5)
let () = assert (check_size 500 = 500)
(* [big_lines] is a counter that [incr] adds one to. Topic 13 explains these. *)
let () = assert (!big_lines = 1)
let () = assert (announce "Ada" 10 = 11)
