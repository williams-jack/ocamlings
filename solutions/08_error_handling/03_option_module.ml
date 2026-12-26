let find_age name = List.assoc_opt name [ ("Ada", 36); ("Alan", 41); ("Grace", 52) ]

(* Grace has no manager, and nobody knows how old Linus is. *)
let find_manager name =
  List.assoc_opt name [ ("Ada", "Grace"); ("Alan", "Ada"); ("Bob", "Linus") ]

let age_or_zero name = Option.value (find_age name) ~default:0
let age_next_year name = Option.map (fun age -> age + 1) (find_age name)
let manager_age name = Option.bind (find_manager name) find_age
let second_manager name = Option.bind (find_manager name) find_manager

let describe_manager name =
  manager_age name
  |> Option.map (Printf.sprintf "manager is %d")
  |> Option.value ~default:"unknown"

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
