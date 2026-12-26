(* Matching on an option again and again gets long. The Option module has
   functions for what you do most often:

     Option.value option ~default:0       the value, or else 0
     Option.map f option                  applies [f] to the value, if there is one
     Option.bind option f                 the same, if [f] returns an option

   With [Option.map], a function that returns an option gives you an option in an
   option. [Option.bind] doesn't. Do not use [match] in this exercise. *)

let find_age name = List.assoc_opt name [ ("Ada", 36); ("Alan", 41); ("Grace", 52) ]

(* Grace has no manager, and nobody knows how old Linus is. *)
let find_manager name =
  List.assoc_opt name [ ("Ada", "Grace"); ("Alan", "Ada"); ("Bob", "Linus") ]

(* TODO: Return 0 for unknown people. Use Option.value. *)
let age_or_zero name = find_age name

(* TODO: Return an option holding the age plus one. Use Option.map. *)
let age_next_year name = find_age name + 1

(* TODO: Return the age of someone's manager, if both the manager and the age are
   known. *)
let manager_age name = failwith "TODO"

(* TODO: Return the manager of someone's manager, if there is one. *)
let second_manager name = failwith "TODO"

(* TODO: Return a text such as "manager is 52", or "unknown". Write one pipeline
   that starts with [manager_age name]. *)
let describe_manager name = failwith "TODO"

(* Tests *)
let () = assert (age_or_zero "Ada" = 36)
let () = assert (age_or_zero "Bob" = 0)
let () = assert (age_next_year "Alan" = Some 42)
let () = assert (age_next_year "Bob" = None)
let () = assert (manager_age "Ada" = Some 52)
let () = assert (manager_age "Grace" = None)
let () = assert (manager_age "Bob" = None)
let () = assert (second_manager "Alan" = Some "Grace")
let () = assert (second_manager "Ada" = None)
let () = assert (describe_manager "Alan" = "manager is 36")
let () = assert (describe_manager "Bob" = "unknown")
