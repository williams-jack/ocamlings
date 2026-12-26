(* Time to combine what you know: a module with an abstract type, a map, folds and
   sorting. The signature is the specification, so read it first. *)

module Word_count : sig
  type t

  (* Words are separated by one or more spaces. Uppercase and lowercase don't
     matter. The characters . , ! and ? at the start or the end of a word are not
     part of it. *)
  val of_text : string -> t

  (* 0 for a word that is not in the text. *)
  val count : string -> t -> int

  (* How many different words there are. *)
  val distinct : t -> int

  (* The [n] most frequent words with their counts, highest first. Words with the
     same count are in alphabetical order. If there are fewer than [n] words, all
     of them. *)
  val top : int -> t -> (string * int) list

  (* The counts for two texts together. *)
  val merge : t -> t -> t
end = struct
  module String_map = Map.Make (String)

  type t = int String_map.t

  let count word counts = failwith "TODO"
  let of_text text = failwith "TODO"
  let distinct counts = failwith "TODO"
  let top n counts = failwith "TODO"
  let merge a b = failwith "TODO"
end

(* Tests *)
let counts = Word_count.of_text "The camel saw the other camel, and  the ox!"
let () = assert (Word_count.count "the" counts = 3)
let () = assert (Word_count.count "The" counts = 3)
let () = assert (Word_count.count "ox" counts = 1)
let () = assert (Word_count.count "horse" counts = 0)
let () = assert (Word_count.distinct counts = 6)
let () = assert (Word_count.top 2 counts = [ ("the", 3); ("camel", 2) ])
(* "and" comes first among the words that appear once. *)
let () =
  assert (Word_count.top 3 counts = [ ("the", 3); ("camel", 2); ("and", 1) ])
let () = assert (Word_count.top 0 counts = [])
let () = assert (List.length (Word_count.top 100 counts) = 6)
let () = assert (Word_count.distinct (Word_count.of_text " ... ") = 0)
let () = assert (Word_count.count "3.5" (Word_count.of_text "Is it 3.5?!") = 1)
let both = Word_count.merge counts (Word_count.of_text "An ox. A camel.")
let () = assert (Word_count.top 3 both = [ ("camel", 3); ("the", 3); ("ox", 2) ])
