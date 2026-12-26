(* Loops are for doing things, so they are mostly used together with references:

     for i = 1 to 3 do                    1, 2 and 3: both limits count
       Printf.printf "%d\n" i
     done;
     for i = 3 downto 1 do ... done;      3, 2 and 1
     while !n > 0 do                      as long as the condition is true
       n := !n / 10
     done

   There is no "break". To stop early, let the condition of a [while] become
   false. Do not use recursion in this exercise. *)

(* TODO: Add the numbers from 1 to [n], including [n]. Change only the limits. *)
let sum_to n =
  let total = ref 0 in
  for i = 1 to n - 1 do
    total := !total + i
  done;
  !total

(* TODO: Count how often [n] can be halved before it reaches 1. Change only
   [false]. *)
let halvings n =
  let n = ref n and count = ref 0 in
  while false do
    n := !n / 2;
    incr count
  done;
  !count

(* TODO: Make a list of the first [count] multiples of [n]: [multiples 7 3] is
   [7; 14; 21]. Use [for] with [downto], and add each number to the front of the
   list. *)
let multiples n count = failwith "TODO"

(* TODO: Return true if [n] is a prime number: it is 2 or more, and no number from
   2 on divides it except for [n] itself. Use [while], and stop as soon as you
   know the answer. It is enough to try divisors [d] for as long as
   [d * d <= n]. *)
let is_prime n = failwith "TODO"

(* TODO: Draw a triangle with [size] lines, using one loop inside another. For 3
   it is "*\n**\n***\n". Buffer.create 16 makes an empty text that you can add to,
   with Buffer.add_char buffer '*'. Buffer.contents buffer turns it into a
   string. *)
let triangle size = failwith "TODO"

(* Tests *)
let () = assert (sum_to 4 = 10)
let () = assert (halvings 1 = 0)
let () = assert (halvings 8 = 3)
let () = assert (multiples 7 3 = [ 7; 14; 21 ])
let () = assert (multiples 7 0 = [])
let () =
  assert (List.filter is_prime [ 0; 1; 2; 3; 4; 5; 9; 25; 97 ] = [ 2; 3; 5; 97 ])
let () = assert (is_prime 1_000_003)
let () = assert (triangle 3 = "*\n**\n***\n")
let () = assert (triangle 0 = "")
