let words text =
  let rec drop_empty list =
    match list with
    | [] -> []
    | "" :: rest -> drop_empty rest
    | word :: rest -> word :: drop_empty rest
  in
  drop_empty (String.split_on_char ' ' text)

let acronym text =
  let rec initials list =
    match list with
    | [] -> ""
    | word :: rest -> String.sub word 0 1 ^ initials rest
  in
  String.uppercase_ascii (initials (words text))

let longest_word text =
  let rec loop best list =
    match list with
    | [] -> best
    | word :: rest ->
        loop (if String.length word > String.length best then word else best) rest
  in
  loop "" (words text)

(* An empty line means that no word has been put on it yet. *)
let wrap width text =
  let rec fill line list =
    match list with
    | [] -> if line = "" then [] else [ line ]
    | word :: rest ->
        let longer = if line = "" then word else line ^ " " ^ word in
        if line = "" || String.length longer <= width then fill longer rest
        else line :: fill "" list
  in
  fill "" (words text)

(* Tests *)
let () = assert (words "the brown camel" = [ "the"; "brown"; "camel" ])
let () = assert (words "  the   camel " = [ "the"; "camel" ])
let () = assert (words "" = [])
let () = assert (words "   " = [])
let () = assert (acronym "portable network graphics" = "PNG")
let () = assert (acronym " in  my opinion" = "IMO")
let () = assert (acronym "" = "")
let () = assert (longest_word "a big red camel sleeps" = "sleeps")
let () = assert (longest_word "one two" = "one")
let () = assert (longest_word "" = "")
let () =
  assert (
    wrap 9 "the camel is on the hill"
    = [ "the camel"; "is on the"; "hill" ])
let () = assert (wrap 100 "the  camel" = [ "the camel" ])
let () = assert (wrap 4 "a dromedary is it" = [ "a"; "dromedary"; "is"; "it" ])
let () = assert (wrap 10 "" = [])
