(* [let name = value] gives a value a name. Later definitions can use it:

     let side = 5
     let square_area = side * side

   Names start with a lowercase letter or an underscore. A name that starts with
   a capital letter means something else in OCaml, as you will see later. *)

(* TODO: Make these two definitions compile. The first needs one more keyword.
   In the second, change one letter. *)
width = 4
let Depth = 2
let height = 3

(* TODO: Replace each 0 with a calculation that uses the names above.
   - [area] is the area of the front: width times height.
   - [perimeter] is the distance around the front.
   - [volume] uses [area] and [depth]. *)
let area = 0
let perimeter = 0
let volume = 0

(* Tests *)
let () = assert (width = 4)
let () = assert (depth = 2)
let () = assert (area = 12)
let () = assert (perimeter = 14)
let () = assert (volume = 24)
