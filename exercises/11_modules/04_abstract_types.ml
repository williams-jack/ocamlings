(* When a type is abstract, only its module can make and change values of that
   type. So if the module checks something once, it stays true everywhere: if you
   have an [Email.t], you know that it was checked. *)

module Email : sig
  type t
  val of_string : string -> t option
  val to_string : t -> string
  val domain : t -> string
  val equal : t -> t -> bool
end = struct
  type t = string

  (* TODO: Return None, unless there is exactly one '@' in the text, with
     something in front of it and something behind it. *)
  let of_string text = text
  let to_string email = email

  (* TODO: Return the part after the '@'. Every [t] has one, so there is no need
     for an option here. *)
  let domain email = failwith "TODO"

  (* TODO: Two addresses are equal if they differ only in uppercase and
     lowercase. *)
  let equal a b = failwith "TODO"
end

(* TODO: Make this compile. Do not change the signature. *)
let email_length email = String.length email

(* TODO: Return the addresses that belong to [domain], in the same order. Leave
   out any text that is not an address. Use what the module gives you. *)
let addresses_at domain texts = failwith "TODO"

(* Tests *)
let () = assert (Email.of_string "nope" = None)
let () = assert (Email.of_string "@" = None)
let () = assert (Email.of_string "a@" = None && Email.of_string "@b.c" = None)
let () = assert (Email.of_string "a@b@c" = None)
let () = assert (Option.map email_length (Email.of_string "a@b.c") = Some 5)
let () =
  assert (
    Option.map Email.domain (Email.of_string "ada@camel.org")
    = Some "camel.org")
let same a b =
  match (Email.of_string a, Email.of_string b) with
  | Some a, Some b -> Email.equal a b
  | _ -> false
let () = assert (same "Ada@camel.org" "ada@CAMEL.org")
let () = assert (not (same "ada@camel.org" "alan@camel.org"))
let texts = [ "ada@camel.org"; "camel.org"; "bob@ox.org"; "al@camel.org" ]
let found = addresses_at "camel.org" texts
let () =
  assert (List.map Email.to_string found = [ "ada@camel.org"; "al@camel.org" ])
