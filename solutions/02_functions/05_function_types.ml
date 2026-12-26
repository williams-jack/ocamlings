let is_long (word : string) : bool = String.length word > 5

let greet () : string = "hello"

let line : char -> int -> string = fun symbol length -> String.make length symbol

(* Nothing is known about 'a, so the only way to return one is to use the argument
   of that type. *)
let first : 'a -> 'b -> 'a = fun a _ -> a

let apply : ('a -> 'b) -> 'a -> 'b = fun f a -> f a

let flip : ('a -> 'b -> 'c) -> 'b -> 'a -> 'c = fun f b a -> f a b

(* Tests *)
let () = assert (is_long "dromedary")
let () = assert (greet () = "hello")
let () = assert (line '-' 3 = "---")
let () = assert (first 1 "one" = 1)
let () = assert (first "one" 1 = "one")
let () = assert (apply String.length "camel" = 5)
let () = assert (flip String.make 'x' 3 = "xxx")
let () = assert (flip ( - ) 1 10 = 9)
