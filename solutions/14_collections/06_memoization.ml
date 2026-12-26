let memoize f =
  let answers = Hashtbl.create 16 in
  fun x ->
    match Hashtbl.find_opt answers x with
    | Some answer -> answer
    | None ->
        let answer = f x in
        Hashtbl.add answers x answer;
        answer

let paths rows columns =
  let answers = Hashtbl.create 16 in
  let rec count (rows, columns) =
    if rows = 1 || columns = 1 then 1
    else
      match Hashtbl.find_opt answers (rows, columns) with
      | Some answer -> answer
      | None ->
          let answer = count (rows - 1, columns) + count (rows, columns - 1) in
          Hashtbl.add answers (rows, columns) answer;
          answer
  in
  count (rows, columns)

(* Tests *)
let calls = ref 0
let slow_square n =
  incr calls;
  n * n
let square = memoize slow_square
let () = assert (square 5 = 25 && square 5 = 25 && square 6 = 36)
let () = assert (!calls = 2)
(* Every memoized function has a memory of its own. *)
let length = memoize String.length
let () = assert (length "camel" = 5 && length "" = 0)

let () = assert (paths 1 1 = 1 && paths 1 9 = 1)
let () = assert (paths 2 2 = 2)
let () = assert (paths 3 7 = 28)
(* If this takes longer than a second, the table isn't used for every call. *)
let () = assert (paths 18 18 = 2_333_606_220)
