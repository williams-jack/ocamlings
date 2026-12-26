(* A functor is like a function from modules to modules. Its parameter has a
   signature, which lists what the functor needs. Here, [Printer] needs a type and
   a way to turn it into text.

     module type ITEM = sig ... end               names a signature
     module Printer (Item : ITEM) = struct ...    defines a functor
     module Int_printer = Printer (Int_item)      applies it

   Any module will do that has at least what the signature asks for. *)

module type ITEM = sig
  type t
  val to_string : t -> string
end

module Printer (Item : ITEM) = struct
  let show items = "[" ^ String.concat ", " (List.map Item.to_string items) ^ "]"
  let show_option item = Option.fold ~none:"nothing" ~some:Item.to_string item
end

(* TODO: Define the missing module. Do not change anything else. *)

module Int_printer = Printer (Int_item)

type book = { title : string; pages : int }

(* TODO: Make a printer for books. A book looks like this: "Emma (474)". *)

(* TODO: Make a printer for pairs of an int and a string, which look like this:
   "1=one". *)

(* TODO: Make a printer for lists of ints, so that you can print a list of lists.
   Use [Int_printer.show] for the lists inside. *)

(* Tests *)
let () = assert (Int_printer.show [ 1; 2; 3 ] = "[1, 2, 3]")
let () = assert (Int_printer.show [] = "[]")
let () = assert (Int_printer.show_option (Some 5) = "5")
let books = [ { title = "Emma"; pages = 474 }; { title = "Ulysses"; pages = 730 } ]
let () = assert (Book_printer.show books = "[Emma (474), Ulysses (730)]")
let () = assert (Book_printer.show_option None = "nothing")
let () = assert (Pair_printer.show [ (1, "one"); (2, "two") ] = "[1=one, 2=two]")
let () = assert (Ints_printer.show [ [ 1; 2 ]; []; [ 3 ] ] = "[[1, 2], [], [3]]")
