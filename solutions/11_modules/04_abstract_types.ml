module Email : sig
  type t
  val of_string : string -> t option
  val to_string : t -> string
  val domain : t -> string
  val equal : t -> t -> bool
end = struct
  type t = string

  let of_string text =
    match String.split_on_char '@' text with
    | [ name; domain ] when name <> "" && domain <> "" -> Some text
    | _ -> None

  let to_string email = email

  let domain email =
    let start = String.index email '@' + 1 in
    String.sub email start (String.length email - start)

  let equal a b = String.lowercase_ascii a = String.lowercase_ascii b
end

(* Outside the module, nobody knows that an address is a string. *)
let email_length email = String.length (Email.to_string email)

let addresses_at domain texts =
  texts
  |> List.filter_map Email.of_string
  |> List.filter (fun email -> Email.domain email = domain)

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
