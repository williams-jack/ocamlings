(* [include] copies everything from a module into the one you are writing. This
   makes a larger version of it:

     module Bigger_int = struct
       include Int
       let double n = n * 2
     end

   [Bigger_int.abs] works now, and so does [Bigger_int.double]. If you define a
   name that was included, your new definition replaces it, but only in your
   module. *)

(* TODO: Give Text everything that String has. Add one line. *)
module Text = struct
  let shout text = String.uppercase_ascii text ^ "!"

  (* TODO: Replace the [equal] from String with one that ignores the difference
     between uppercase and lowercase. *)
end

(* TODO: Make a larger version of the List module, with:
   - [sum], which adds up a list of ints
   - [last], which returns the last element as an option
   - [take n list], which returns the first [n] elements, or all if there are fewer
   - [hd], which returns an option instead of raising an exception *)
module My_list = struct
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
