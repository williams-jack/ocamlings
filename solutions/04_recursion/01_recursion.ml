let rec factorial n = if n = 0 then 1 else n * factorial (n - 1)
let rec digits n = if n < 10 then 1 else 1 + digits (n / 10)

let rec power base exponent =
  if exponent = 0 then 1 else base * power base (exponent - 1)

(* a mod b is always smaller than b, so b keeps shrinking until it is 0. *)
let rec gcd a b = if b = 0 then a else gcd b (a mod b)

let rec binary n =
  if n < 2 then string_of_int n else binary (n / 2) ^ string_of_int (n mod 2)

(* Tests *)
let () = assert (factorial 5 = 120)
let () = assert (digits 0 = 1)
let () = assert (digits 10 = 2)
let () = assert (digits 2026 = 4)
let () = assert (power 2 10 = 1024)
let () = assert (power 7 0 = 1)
let () = assert (power 0 3 = 0)
let () = assert (gcd 12 18 = 6)
let () = assert (gcd 18 12 = 6)
let () = assert (gcd 7 13 = 1)
let () = assert (gcd 5 0 = 5)
let () = assert (binary 0 = "0")
let () = assert (binary 1 = "1")
let () = assert (binary 6 = "110")
let () = assert (binary 1024 = "10000000000")
