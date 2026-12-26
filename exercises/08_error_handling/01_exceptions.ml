(* An exception stops a calculation and jumps to the nearest handler. [raise]
   starts one and [try] handles it:

     exception Too_long of string

     let check_name name =
       if String.length name > 20 then raise (Too_long name) else name

     let short_name name =
       try check_name name with
       | Too_long _ -> "?"

   An exception that has no case in the [with] part keeps going. Don't write
   [with _ -> ...]: that also hides the mistakes that you would like to know
   about.

   [failwith "TODO"], which you have replaced so often by now, raises
   [Failure "TODO"]. *)

exception Negative of int

(* TODO: Raise Negative with the number, if it is below zero. Otherwise return
   it. *)
let check n = n

(* TODO: Return 0 when the name is missing. Handle only the Not_found
   exception. *)
let score name = List.assoc name [ ("Ada", 10); ("Alan", 8) ]

(* TODO: Turn a text into an int, or return [default] if it isn't one.
   [int_of_string] raises Failure with a message then. Handle only that
   exception. *)
let parse_or default text = failwith "TODO"

(* TODO: Add up the numbers. Use [check] for each of them, and let its exception
   escape. *)
let rec checked_sum numbers = failwith "TODO"

(* TODO: Call [f ()] and return a text about what happened: "result 5" if it
   returns 5, "negative -5" for Negative and "failure: oops" for [Failure "oops"].
   All other exceptions must escape. *)
let report f = failwith "TODO"

(* Tests *)
let () = assert (check 5 = 5)
let () = assert (check 0 = 0)
(* A [match] can handle exceptions as well as values. *)
let () =
  assert (match check (-5) with _ -> false | exception Negative n -> n = -5)
let () = assert (score "Ada" = 10)
let () = assert (score "Bob" = 0)
let () = assert (parse_or 0 "42" = 42)
let () = assert (parse_or 7 "camel" = 7)
let () = assert (checked_sum [ 1; 2; 3 ] = 6)
let () = assert (checked_sum [] = 0)
let () = assert (report (fun () -> 5) = "result 5")
(* The first negative number is the one that counts. *)
let () = assert (report (fun () -> checked_sum [ 1; -2; -3 ]) = "negative -2")
let () = assert (report (fun () -> failwith "oops") = "failure: oops")
let () =
  assert (
    match report (fun () -> raise Exit) with
    | _ -> false
    | exception Exit -> true)
