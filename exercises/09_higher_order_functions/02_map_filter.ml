(* These replace most of the recursive functions that you wrote for lists:

     List.map String.length [ "a"; "bcd" ]           is [1; 3]
     List.filter (fun n -> n > 1) [ 1; 2; 3 ]        is [2; 3]
     List.mapi (fun i x -> (i, x)) [ "a"; "b" ]      is [(0, "a"); (1, "b")]

   The list comes last, so they work well in a pipeline. *)

let is_even n = n mod 2 = 0

type person = { name : string; age : int }

(* TODO: Swap the two List functions. Change nothing else. *)
let evens list = List.map is_even list
let squares list = List.filter (fun n -> n * n) list

(* TODO: Return the squares of only the even numbers. *)
let squares_of_evens list = failwith "TODO"

(* TODO: Return the names of everyone who is 18 or older, in uppercase. Write one
   pipeline. *)
let adult_names people = failwith "TODO"

(* TODO: Put a number in front of each line, starting with 1: "1. bread". *)
let numbered lines = failwith "TODO"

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
