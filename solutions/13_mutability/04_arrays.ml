let numbers = [| 1; 2; 3 |]

let double_all array =
  for i = 0 to Array.length array - 1 do
    array.(i) <- array.(i) * 2
  done

let swap array i j =
  let old = array.(i) in
  array.(i) <- array.(j);
  array.(j) <- old

(* Stop halfway: going on to the end would swap everything back. *)
let reverse array =
  let last = Array.length array - 1 in
  for i = 0 to (last - 1) / 2 do
    swap array i (last - i)
  done

let sort array =
  let last = Array.length array - 1 in
  for start = 0 to last do
    let smallest = ref start in
    for i = start + 1 to last do
      if array.(i) < array.(!smallest) then smallest := i
    done;
    swap array start !smallest
  done

(* Array.make puts the same value in every position. For the rows, that was one
   and the same array. Array.init calls its function again for each row. *)
let make_grid ~rows ~columns = Array.init rows (fun _ -> Array.make columns 0)

(* Tests *)
let () = double_all numbers
let () = assert (numbers = [| 2; 4; 6 |])
let () = swap numbers 0 2
let () = assert (numbers = [| 6; 4; 2 |])

let reversed list =
  let array = Array.of_list list in
  reverse array;
  Array.to_list array
let () = assert (reversed [ 1; 2; 3 ] = [ 3; 2; 1 ])
let () = assert (reversed [ 1; 2; 3; 4 ] = [ 4; 3; 2; 1 ])
let () = assert (reversed [ 1; 2 ] = [ 2; 1 ])
let () = assert (reversed [ 1 ] = [ 1 ] && reversed [] = [])

let sorted list =
  let array = Array.of_list list in
  sort array;
  Array.to_list array
let () = assert (sorted [ 3; 1; 2; 1 ] = [ 1; 1; 2; 3 ])
let () = assert (sorted [ 1 ] = [ 1 ] && sorted [] = [])

let grid = make_grid ~rows:2 ~columns:3
let () = grid.(0).(1) <- 5
let () = assert (grid = [| [| 0; 5; 0 |]; [| 0; 0; 0 |] |])
