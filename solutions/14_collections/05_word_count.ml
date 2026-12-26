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

  let count word counts =
    let word = String.lowercase_ascii word in
    Option.value (String_map.find_opt word counts) ~default:0

  (* Turning the marks into spaces would split "3.5" in two, so look only at both
     ends. *)
  let rec strip word =
    let is_mark c = String.contains ".,!?" c in
    let length = String.length word in
    if length = 0 then ""
    else if is_mark word.[0] then strip (String.sub word 1 (length - 1))
    else if is_mark word.[length - 1] then strip (String.sub word 0 (length - 1))
    else word

  let of_text text =
    String.split_on_char ' ' (String.lowercase_ascii text)
    |> List.map strip
    |> List.filter (fun word -> word <> "")
    |> List.fold_left
         (fun counts word -> String_map.add word (count word counts + 1) counts)
         String_map.empty

  let distinct = String_map.cardinal

  (* The bindings are in alphabetical order, and a stable sort keeps that order
     for words with the same count. *)
  let top n counts =
    String_map.bindings counts
    |> List.stable_sort (fun (_, a) (_, b) -> compare b a)
    |> List.filteri (fun i _ -> i < n)

  let merge a b = String_map.union (fun _ m n -> Some (m + n)) a b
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
