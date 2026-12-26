module type ITEM = sig
  type t
  val to_string : t -> string
end

module Printer (Item : ITEM) = struct
  let show items = "[" ^ String.concat ", " (List.map Item.to_string items) ^ "]"
  let show_option item = Option.fold ~none:"nothing" ~some:Item.to_string item
end

module Int_item = struct
  type t = int
  let to_string = string_of_int
end

module Int_printer = Printer (Int_item)

type book = { title : string; pages : int }

module Book_printer = Printer (struct
  type t = book
  let to_string { title; pages } = Printf.sprintf "%s (%d)" title pages
end)

module Pair_printer = Printer (struct
  type t = int * string
  let to_string (number, text) = Printf.sprintf "%d=%s" number text
end)

(* A module that you use only once doesn't need a name. *)
module Ints_printer = Printer (struct
  type t = int list
  let to_string = Int_printer.show
end)

(* Tests *)
let () = assert (Int_printer.show [ 1; 2; 3 ] = "[1, 2, 3]")
let () = assert (Int_printer.show [] = "[]")
let () = assert (Int_printer.show_option (Some 5) = "5")
let books = [ { title = "Emma"; pages = 474 }; { title = "Ulysses"; pages = 730 } ]
let () = assert (Book_printer.show books = "[Emma (474), Ulysses (730)]")
let () = assert (Book_printer.show_option None = "nothing")
let () = assert (Pair_printer.show [ (1, "one"); (2, "two") ] = "[1=one, 2=two]")
let () = assert (Ints_printer.show [ [ 1; 2 ]; []; [ 3 ] ] = "[[1, 2], [], [3]]")
