(* A recursive function calls itself, and needs [let rec]. It has a base case,
   which gives an answer right away, and a step that moves towards the base case:

     let rec stars n = if n = 0 then "" else "*" ^ stars (n - 1)

     stars 2  =  "*" ^ stars 1  =  "*" ^ ("*" ^ stars 0)  =  "*" ^ ("*" ^ "")

   If the step never reaches the base case, the function never ends, or you get
   "Stack overflow". Press Ctrl-C to stop it. *)

(* TODO: Make this compile by adding one keyword. *)
let factorial n = if n = 0 then 1 else n * factorial (n - 1)

(* TODO: Count the digits of a number that is 0 or more. Do not convert it to a
   string. *)
let rec digits n = failwith "TODO"

(* TODO: Return [base] to the power [exponent], which is 0 or more. *)
let rec power base exponent = failwith "TODO"

(* TODO: Return the greatest common divisor: the largest number that divides both
   [a] and [b]. Euclid's method: if [b] is 0, the answer is [a]. Otherwise it is
   the greatest common divisor of [b] and the remainder of [a] divided by [b]. *)
let rec gcd a b = failwith "TODO"

(* TODO: Write a number that is 0 or more in binary: 6 is "110". The last digit is
   the remainder after dividing by 2. The digits before it are the number divided
   by 2, in binary. *)
let rec binary n = failwith "TODO"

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
