let is_even n = n mod 2 = 0

type person = { name : string; age : int }

let evens list = List.filter is_even list
let squares list = List.map (fun n -> n * n) list
let squares_of_evens list = squares (evens list)

let adult_names people =
  people
  |> List.filter (fun person -> person.age >= 18)
  |> List.map (fun person -> String.uppercase_ascii person.name)

let numbered lines =
  List.mapi (fun i line -> Printf.sprintf "%d. %s" (i + 1) line) lines

(* Tests *)
let () = assert (evens [ 1; 2; 3; 4 ] = [ 2; 4 ])
let () = assert (squares [ 1; 2; 3 ] = [ 1; 4; 9 ])
let () = assert (squares_of_evens [ 1; 2; 3; 4 ] = [ 4; 16 ])
let () = assert (squares_of_evens [ 1; 3 ] = [])
let ada = { name = "Ada"; age = 36 }
let tim = { name = "Tim"; age = 17 }
let joe = { name = "Joe"; age = 18 }
let people = [ ada; tim; joe ]
let () = assert (adult_names people = [ "ADA"; "JOE" ])
let () = assert (adult_names [] = [])
let () = assert (numbered [ "bread"; "milk" ] = [ "1. bread"; "2. milk" ])
