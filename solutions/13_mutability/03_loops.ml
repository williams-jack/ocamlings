let sum_to n =
  let total = ref 0 in
  for i = 1 to n do
    total := !total + i
  done;
  !total

let halvings n =
  let n = ref n and count = ref 0 in
  while !n > 1 do
    n := !n / 2;
    incr count
  done;
  !count

let multiples n count =
  let list = ref [] in
  for i = count downto 1 do
    list := (n * i) :: !list
  done;
  !list

(* A number without a divisor up to its square root has none after it either:
   divisors come in pairs, and one of the two is always small. *)
let is_prime n =
  let divisor = ref 2 in
  while !divisor * !divisor <= n && n mod !divisor <> 0 do
    incr divisor
  done;
  n >= 2 && !divisor * !divisor > n

let triangle size =
  let buffer = Buffer.create 16 in
  for line = 1 to size do
    for _ = 1 to line do
      Buffer.add_char buffer '*'
    done;
    Buffer.add_char buffer '\n'
  done;
  Buffer.contents buffer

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
