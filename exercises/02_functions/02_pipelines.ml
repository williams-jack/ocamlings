(* [x |> f] is the same as [f x]. It lets you write steps in the order in which
   they happen:

     "camel" |> String.length |> string_of_int       is "5"

   [f @@ x] is the same as [f x] too, but everything to the right of [@@] is
   worked out first, which saves a pair of parentheses. *)

let add_mark text = text ^ "!"

(* TODO: "  hi " should become "HI!". Only reorder the steps. *)
let shout text =
  text
  |> add_mark
  |> String.trim
  |> String.uppercase_ascii

(* TODO: Make this compile by adding one operator. Do not use parentheses. *)
let trimmed_length text = String.length String.trim text

(* TODO: Replace a space with a dash. Leave any other character alone. *)
let dash_for_space c = failwith "TODO"

(* TODO: Turn a title into the end of a web address: "  My First Post " becomes
   "my-first-post". Write one pipeline with three steps. [String.map f text]
   applies the function [f] to every character. *)
let slug title = failwith "TODO"

(* Tests *)
let () = assert (shout "  hi " = "HI!")
let () = assert (trimmed_length "  camel " = 5)
let () = assert (dash_for_space ' ' = '-' && dash_for_space 'a' = 'a')
let () = assert (slug "  My First Post " = "my-first-post")
let () = assert (slug "ocaml" = "ocaml")
let () = assert (slug "   " = "")
