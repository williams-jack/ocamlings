module Text = struct
  include String

  let shout text = uppercase_ascii text ^ "!"
  let equal a b = String.equal (lowercase_ascii a) (lowercase_ascii b)
end

(* Definitions after the include can use fold_left, rev and filteri without
   "List.". *)
module My_list = struct
  include List

  let sum list = fold_left ( + ) 0 list
  let hd list = match list with [] -> None | x :: _ -> Some x
  let last list = hd (rev list)
  let take n list = filteri (fun i _ -> i < n) list
end

(* Tests *)
let () = assert (Text.shout "hi" = "HI!")
let () = assert (Text.length "camel" = 5)
let () = assert (Text.trim " hi " = "hi")
let () = assert (Text.equal "Camel" "cAMEL" && not (Text.equal "camel" "ox"))
(* The original is still the same. *)
let () = assert (not (String.equal "Camel" "cAMEL"))
let () = assert (My_list.length [ 1; 2; 3 ] = 3)
let () = assert (My_list.sum [ 1; 2; 3 ] = 6 && My_list.sum [] = 0)
let () = assert (My_list.last [ 1; 2; 3 ] = Some 3 && My_list.last [] = None)
let () = assert (My_list.take 2 [ "a"; "b"; "c" ] = [ "a"; "b" ])
let () = assert (My_list.take 5 [ "a" ] = [ "a" ])
let () = assert (My_list.hd [ 1; 2 ] = Some 1 && My_list.hd [] = None)
