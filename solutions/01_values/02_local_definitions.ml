let seconds_in hours =
  let minutes = hours * 60 in
  minutes * 60

let x = 1
let result = let x = x + 1 in x * 10

(* The inner x hides the outer one, but only after its own [in]. *)
let expected_x = 1
let expected_result = 20

let minutes_left length played =
  let seconds = max 0 (length - played) in
  let minutes = seconds / 60 in
  minutes

(* Tests *)
let () = assert (seconds_in 2 = 7200)
let () = assert (x = expected_x)
let () = assert (result = expected_result)
let () = assert (minutes_left 3600 0 = 60)
let () = assert (minutes_left 3600 3540 = 1)
let () = assert (minutes_left 3600 3541 = 0)
let () = assert (minutes_left 3600 9999 = 0)
