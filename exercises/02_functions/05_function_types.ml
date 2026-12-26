(* OCaml works out types for you, and you can write them down as well:

     let repeat (count : int) (c : char) : string = String.make count c

   The type of [repeat] is [int -> char -> string]: it takes an int, then a char,
   and returns a string. ['a] stands for any type. [fun x -> x] has the type
   ['a -> 'a], so its result has the same type as its argument. *)

(* TODO: Fix the types to match the code. Change only the annotations. *)

let is_long (word : string) : int = String.length word > 5

let greet () : unit = "hello"

let line : int -> char -> string = fun symbol length -> String.make length symbol

(* TODO: Now the other way round: write functions that have these types. Each type
   leaves you only one sensible choice, if you use every argument that you can.
   Replace only the part after the last [=]. *)

let first : 'a -> 'b -> 'a = fun _ -> failwith "TODO"

let apply : ('a -> 'b) -> 'a -> 'b = fun _ -> failwith "TODO"

let flip : ('a -> 'b -> 'c) -> 'b -> 'a -> 'c = fun _ -> failwith "TODO"

(* Tests *)
let () = assert (is_long "dromedary")
let () = assert (greet () = "hello")
let () = assert (line '-' 3 = "---")
let () = assert (first 1 "one" = 1)
let () = assert (first "one" 1 = "one")
let () = assert (apply String.length "camel" = 5)
let () = assert (flip String.make 'x' 3 = "xxx")
let () = assert (flip ( - ) 1 10 = 9)
