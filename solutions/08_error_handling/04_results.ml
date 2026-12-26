type age_error =
  | Not_a_number of string
  | Negative of int
  | Too_old of int

let parse_age text =
  match int_of_string_opt text with
  | Some age when age < 0 -> Error (Negative age)
  | Some age when age > 150 -> Error (Too_old age)
  | Some age -> Ok age
  | None -> Error (Not_a_number text)

let describe error =
  match error with
  | Not_a_number text -> Printf.sprintf "'%s' is not a number" text
  | Negative age -> Printf.sprintf "%d is negative" age
  | Too_old age -> Printf.sprintf "%d is too old" age

let show_age text =
  match parse_age text with
  | Ok age -> Printf.sprintf "age %d" age
  | Error error -> describe error

(* The nested match is easy to get wrong when there are more steps. The next
   exercise shows a shorter way to write it. *)
let rec parse_ages texts =
  match texts with
  | [] -> Ok []
  | text :: rest -> (
      match parse_age text with
      | Error error -> Error error
      | Ok age -> (
          match parse_ages rest with
          | Error error -> Error error
          | Ok ages -> Ok (age :: ages)))

(* Tests *)
let () = assert (parse_age "36" = Ok 36)
let () = assert (parse_age "0" = Ok 0)
let () = assert (parse_age "150" = Ok 150)
let () = assert (parse_age "151" = Error (Too_old 151))
let () = assert (parse_age "-1" = Error (Negative (-1)))
let () = assert (parse_age "old" = Error (Not_a_number "old"))
let () = assert (describe (Not_a_number "old") = "'old' is not a number")
let () = assert (show_age "36" = "age 36")
let () = assert (show_age "-1" = "-1 is negative")
let () = assert (show_age "151" = "151 is too old")
let () = assert (parse_ages [ "1"; "2" ] = Ok [ 1; 2 ])
let () = assert (parse_ages [] = Ok [])
let () = assert (parse_ages [ "1"; "x"; "-1" ] = Error (Not_a_number "x"))
