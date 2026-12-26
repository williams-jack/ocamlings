let ( let* ) = Result.bind

let parse text =
  match int_of_string_opt text with
  | Some n -> Ok n
  | None -> Error ("bad number: " ^ text)

let divide a b = if b = 0 then Error "division by zero" else Ok (a / b)

let divide_text a b =
  let* a = parse a in
  let* b = parse b in
  divide a b

type date = { year : int; month : int; day : int }

let days_in_month year month =
  let is_leap = year mod 4 = 0 && (year mod 100 <> 0 || year mod 400 = 0) in
  match month with
  | 2 -> if is_leap then 29 else 28
  | 4 | 6 | 9 | 11 -> 30
  | _ -> 31

let check condition message = if condition then Ok () else Error message

let parse_date text =
  match String.split_on_char '-' text with
  | [ year; month; day ] ->
      let* year = parse year in
      let* month = parse month in
      let* day = parse day in
      let* () = check (1 <= month && month <= 12) "bad month" in
      let* () = check (1 <= day && day <= days_in_month year month) "bad day" in
      Ok { year; month; day }
  | _ -> Error ("bad date: " ^ text)

(* Compare this with [parse_ages] in the previous exercise. *)
let rec parse_dates texts =
  match texts with
  | [] -> Ok []
  | text :: rest ->
      let* date = parse_date text in
      let* dates = parse_dates rest in
      Ok (date :: dates)

(* Tests *)
let () = assert (divide_text "12" "4" = Ok 3)
let () = assert (divide_text "12" "0" = Error "division by zero")
(* The first error wins. *)
let () = assert (divide_text "x" "y" = Error "bad number: x")
let () = assert (check true "no" = Ok () && check false "no" = Error "no")
let () =
  assert (parse_date "2026-12-28" = Ok { year = 2026; month = 12; day = 28 })
let () = assert (parse_date "2026-12" = Error "bad date: 2026-12")
let () = assert (parse_date "" = Error "bad date: ")
let () = assert (parse_date "2026-xx-28" = Error "bad number: xx")
let () = assert (parse_date "2026-13-99" = Error "bad month")
let () = assert (parse_date "2026-04-31" = Error "bad day")
let () = assert (parse_date "2026-02-29" = Error "bad day")
let () =
  assert (parse_date "2024-02-29" = Ok { year = 2024; month = 2; day = 29 })
let () =
  assert (parse_dates [ "2026-01-01"; "2026-00-01"; "x" ] = Error "bad month")
let () =
  assert (
    parse_dates [ "2026-01-01" ]
    = Ok [ { year = 2026; month = 1; day = 1 } ])
