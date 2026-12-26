module String_set = Set.Make (String)

let count_distinct words = String_set.cardinal (String_set.of_list words)

let common a b =
  String_set.(elements (inter (of_list a) (of_list b)))

let shopping_list ~needed ~present =
  String_set.(elements (diff (of_list needed) (of_list present)))

(* List.mem would work too, but it goes through all the earlier words every
   time. *)
let first_repeated words =
  let rec check seen words =
    match words with
    | [] -> None
    | word :: rest ->
        if String_set.mem word seen then Some word
        else check (String_set.add word seen) rest
  in
  check String_set.empty words

(* Tests *)
let () = assert (count_distinct [ "a"; "b"; "a" ] = 2)
let () = assert (count_distinct [] = 0)
let () = assert (String_set.mem "x" (String_set.of_list [ "x"; "y" ]))
let () = assert (common [ "c"; "a"; "b"; "a" ] [ "a"; "c"; "d" ] = [ "a"; "c" ])
let () = assert (common [ "a" ] [] = [])
let () =
  assert (
    shopping_list ~needed:[ "salt"; "flour"; "eggs" ] ~present:[ "salt"; "tea" ]
    = [ "eggs"; "flour" ])
let () = assert (first_repeated [ "a"; "b"; "b"; "a" ] = Some "b")
let () = assert (first_repeated [ "a"; "b" ] = None)
let () = assert (first_repeated [] = None)
