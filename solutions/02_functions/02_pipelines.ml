let add_mark text = text ^ "!"

let shout text =
  text
  |> String.trim
  |> add_mark
  |> String.uppercase_ascii

let trimmed_length text = String.length @@ String.trim text
let dash_for_space c = if c = ' ' then '-' else c

(* Trim before replacing: otherwise the outer spaces become dashes. *)
let slug title =
  title
  |> String.trim
  |> String.lowercase_ascii
  |> String.map dash_for_space

(* Tests *)
let () = assert (shout "  hi " = "HI!")
let () = assert (trimmed_length "  camel " = 5)
let () = assert (dash_for_space ' ' = '-' && dash_for_space 'a' = 'a')
let () = assert (slug "  My First Post " = "my-first-post")
let () = assert (slug "ocaml" = "ocaml")
let () = assert (slug "   " = "")
