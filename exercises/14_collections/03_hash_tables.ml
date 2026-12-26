(* A hash table connects keys to values too, but it changes in place, and it needs
   no functor:

     let ages = Hashtbl.create 16                  16 is only a guess of its size
     Hashtbl.replace ages "Ada" 36                 adds or replaces a pair
     Hashtbl.find_opt ages "Ada"                   is Some 36
     Hashtbl.fold (fun key value result -> ...) ages start

   The order of the elements is unspecified, so sort them if the order matters. *)

(* TODO: Count how often each letter appears. The table must hold every letter
   only once. *)
let count_letters text =
  let counts = Hashtbl.create 16 in
  let count letter =
    let current = Hashtbl.find counts letter in
    Hashtbl.add counts letter (current + 1)
  in
  String.iter count text;
  counts

(* TODO: Return the most frequent letter, if there is one. If several letters are
   equally frequent, return the one that comes first in the alphabet. *)
let most_frequent text = failwith "TODO"

(* TODO: Return a text with the same letters in alphabetical order: "camel"
   becomes "acelm". String.to_seq, List.of_seq, List.to_seq and String.of_seq turn
   a string into a list of characters and back. *)
let sort_letters word = failwith "TODO"

(* TODO: Two words are anagrams if they have the same letters. Return the groups
   of two or more anagrams. The words in each group are in alphabetical order, and
   so are the groups. Use a hash table with the sorted letters as the key. *)
let anagrams words = failwith "TODO"

(* Tests *)
let counts = count_letters "mammal"
let () = assert (Hashtbl.find counts 'm' = 3)
let () = assert (Hashtbl.find counts 'l' = 1)
let () = assert (Hashtbl.length counts = 3)
let () = assert (most_frequent "mammal" = Some 'm')
let () = assert (most_frequent "zebra" = Some 'a')
let () = assert (most_frequent "" = None)
let () = assert (sort_letters "camel" = "acelm" && sort_letters "" = "")
let () =
  assert (
    anagrams [ "tea"; "ox"; "own"; "eat"; "now"; "ate"; "won" ]
    = [ [ "ate"; "eat"; "tea" ]; [ "now"; "own"; "won" ] ])
let () = assert (anagrams [ "ox"; "yak" ] = [])
