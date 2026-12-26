(* When every step can fail, you would need a [match] inside a [match] inside a
   [match]. A binding operator does that for you. With the definition of [let*]
   below,

     let* n = parse text in
     Ok (n + 1)

   means the same as

     match parse text with
     | Error error -> Error error
     | Ok n -> Ok (n + 1)

   So [n] is the value inside the Ok, and the first Error ends the whole
   calculation. *)

let ( let* ) = Result.bind

let parse text =
  match int_of_string_opt text with
  | Some n -> Ok n
  | None -> Error ("bad number: " ^ text)

let divide a b = if b = 0 then Error "division by zero" else Ok (a / b)

(* TODO: Make this compile by adding only two characters. *)
let divide_text a b =
  let a = parse a in
  let b = parse b in
  divide a b

type date = { year : int; month : int; day : int }

let days_in_month year month =
  let is_leap = year mod 4 = 0 && (year mod 100 <> 0 || year mod 400 = 0) in
  match month with
  | 2 -> if is_leap then 29 else 28
  | 4 | 6 | 9 | 11 -> 30
  | _ -> 31

(* TODO: Return [Ok ()] if [condition] is true, and otherwise [Error message]. You
   can use it in the next function like this: [let* () = check (n > 0) "too small"
   in ...] *)
let check condition message = failwith "TODO"

(* TODO: Turn "2026-12-28" into a date. Check these things in this order:
   - there must be three parts, or else the error is "bad date: " and the text
   - each part must be a number, or else you get the error from [parse]
   - the month must be from 1 to 12, or else the error is "bad month"
   - the day must exist in that month, or else the error is "bad day" *)
let parse_date text = failwith "TODO"

(* TODO: Turn all the texts into dates. The first error wins. *)
let rec parse_dates texts = failwith "TODO"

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
