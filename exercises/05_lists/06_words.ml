(* Two functions go from text to a list and back:

     String.split_on_char ',' "a,b,,c"       is ["a"; "b"; ""; "c"]
     String.concat " + " [ "1"; "2" ]        is "1 + 2"

   As you can see, two separators in a row give an empty string. With these and
   your own recursive functions, you can already process real text. *)

(* TODO: Split a text into words. Words can have several spaces between them, and
   there can be spaces at the start and the end. The result must not contain any
   empty strings, so write a recursive function that removes them. *)
let words text = failwith "TODO"

(* TODO: Return the first letters of all the words, in uppercase: "portable
   network graphics" becomes "PNG". *)
let acronym text = failwith "TODO"

(* TODO: Return the longest word. If several are equally long, return the first of
   them. A text without words gives "". *)
let longest_word text = failwith "TODO"

(* TODO: Break a text into lines of at most [width] characters. Put as many words
   on each line as will fit, with one space in between. A word that is longer than
   [width] gets a line of its own. Challenge: do it with a single recursive
   function that takes the current line and the words that are left. *)
let wrap width text = failwith "TODO"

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
