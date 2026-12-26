(* [Printf.sprintf] builds a string from a format and one argument for each
   placeholder in it:

     %d   an int             %5d    at least 5 wide, filled up with spaces
     %s   a string           %02d   at least 2 wide, filled up with zeros
     %f   a float            %.1f   with 1 decimal
     %c   a char             %%     a percent sign

   The compiler checks that the arguments fit the format. *)

(* TODO: Produce "Ada scored 9.50". Change only the format string. *)
let line = Printf.sprintf "%d scored %d" "Ada" 9.5

(* TODO: Turn a number of cents into a price: 1999 becomes "$19.99" and 5 becomes
   "$0.05". Use ints only. *)
let price_label cents = failwith "TODO"

(* TODO: Turn a number of seconds into a time: 3725 becomes "1:02:05", and 59
   becomes "0:00:59". *)
let clock seconds = failwith "TODO"

(* TODO: Make a row for a table. The name is on the left, filled up with spaces to
   10 characters. The score is on the right, in 4 characters. A "|" goes on both
   ends and in between: "|Ada       |  95|". *)
let row name score = failwith "TODO"

(* Tests *)
let () = assert (line = "Ada scored 9.50")
let () = assert (price_label 1999 = "$19.99")
let () = assert (price_label 5 = "$0.05")
let () = assert (price_label 200 = "$2.00")
let () = assert (clock 3725 = "1:02:05")
let () = assert (clock 59 = "0:00:59")
let () = assert (clock 36_000 = "10:00:00")
let () = assert (row "Ada" 95 = "|Ada       |  95|")
let () = assert (row "Grace" 100 = "|Grace     | 100|")
