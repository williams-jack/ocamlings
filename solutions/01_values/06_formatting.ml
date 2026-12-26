let line = Printf.sprintf "%s scored %.2f" "Ada" 9.5
let price_label cents = Printf.sprintf "$%d.%02d" (cents / 100) (cents mod 100)

let clock seconds =
  let hours = seconds / 3600 in
  let minutes = seconds / 60 mod 60 in
  Printf.sprintf "%d:%02d:%02d" hours minutes (seconds mod 60)

(* A minus sign in the placeholder moves the text to the left. *)
let row name score = Printf.sprintf "|%-10s|%4d|" name score

(* Tests *)
let () = assert (line = "Ada scored 9.50")
let () = assert (price_label 1999 = "$19.99")
let () = assert (price_label 5 = "$0.05")
let () = assert (price_label 200 = "$2.00")
let () = assert (clock 3725 = "1:02:05")
let () = assert (clock 59 = "0:00:59")
let () = assert (clock 36_000 = "10:00:00")
let () = assert (row "Ada" 95 = "|Ada       |  95|")
let () = assert (row "Grace" 100 = "|Grace     | 100|")
