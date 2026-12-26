module Counter : sig
  type t
  val zero : t
  val increment : t -> t
  val decrement : t -> t
  val to_int : t -> int
end = struct
  type t = int
  let zero = 0
  let increment n = n + 1
  let decrement n = max 0 (n - 1)
  let to_int n = n
end

(* With t abstract and clamp hidden, no code outside can make a percentage that is
   not between 0 and 100. *)
module Percent : sig
  type t
  val of_int : int -> t
  val of_fraction : int -> int -> t option
  val add : t -> t -> t
  val to_int : t -> int
  val describe : ?unit:string -> t -> string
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
