let count_letters text =
  let counts = Hashtbl.create 16 in
  let count letter =
    let current = Option.value (Hashtbl.find_opt counts letter) ~default:0 in
    Hashtbl.replace counts letter (current + 1)
  in
  String.iter count text;
  counts

(* The result must not depend on the order of the table, so ties are decided
   here. *)
let most_frequent text =
  let better letter count best =
    match best with
    | Some (other, most)
      when most > count || (most = count && other < letter) -> best
    | _ -> Some (letter, count)
  in
  Hashtbl.fold better (count_letters text) None |> Option.map fst

let sort_letters word =
  String.to_seq word |> List.of_seq |> List.sort compare
  |> List.to_seq |> String.of_seq

let anagrams words =
  let groups = Hashtbl.create 16 in
  let add word =
    let key = sort_letters word in
    let group = Option.value (Hashtbl.find_opt groups key) ~default:[] in
    Hashtbl.replace groups key (word :: group)
  in
  List.iter add words;
  Hashtbl.fold (fun _ group list -> List.sort compare group :: list) groups []
  |> List.filter (fun group -> List.length group > 1)
  |> List.sort compare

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
