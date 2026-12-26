(* A signature says what a module shows to the outside. Everything else is hidden:

     module Dice : sig
       type t                          a type, without saying what it really is
       val sides : int                 a value and its type
       val roll : t -> int             a function and its type
     end = struct
       ...
     end

   For the type of a function, look at what it takes and what it returns. *)

(* TODO: Make [to_int] available outside the module, by changing the signature.
   Then add a function [decrement] to the module and the signature. A counter
   never goes below 0. *)
module Counter : sig
  type t
  val zero : t
  val increment : t -> t
end = struct
  type t = int
  let zero = 0
  let increment n = n + 1
  let to_int n = n
end

(* TODO: Write the signature. Keep [t] abstract, by not saying that it is an int.
   Show everything except [clamp], which is only a helper. [describe] takes an
   optional argument, and in a type that is written as [?name:type ->]. *)
module Percent : sig
end = struct
  type t = int
  let clamp n = max 0 (min 100 n)
  let of_int n = clamp n
  let of_fraction part whole =
    if whole = 0 then None else Some (clamp (100 * part / whole))
  let add a b = clamp (a + b)
  let to_int percent = percent
  let describe ?(unit = "%") percent = string_of_int percent ^ unit
end

(* Tests *)
let two = Counter.increment (Counter.increment Counter.zero)
let () = assert (Counter.to_int two = 2)
let () = assert (Counter.to_int (Counter.decrement two) = 1)
let () = assert (Counter.decrement Counter.zero = Counter.zero)

let most = Percent.of_int 80
let () = assert (Percent.to_int most = 80)
let () = assert (Percent.to_int (Percent.add most most) = 100)
let () = assert (Percent.of_fraction 1 0 = None)
let () = assert (Option.map Percent.to_int (Percent.of_fraction 1 4) = Some 25)
let () = assert (Percent.describe most = "80%")
let () = assert (Percent.describe ~unit:" percent" most = "80 percent")
(* If the signature showed the helper, it would hide this [clamp] here, and the
   types would no longer match. *)
let clamp = "outside"
let () = assert (Percent.(clamp) = "outside")
