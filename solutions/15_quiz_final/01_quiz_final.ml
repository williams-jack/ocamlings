module type NODE = sig
  type t
  val compare : t -> t -> int
end

module type PLAN = sig
  type node
  type t

  val empty : t

  (* Add a node and the nodes that must be built before it. Those become nodes of
     the plan too, even if they are never added themselves. If the node is there
     already, it keeps what it needed before and gets the new needs as well. *)
  val add : node -> needs:node list -> t -> t

  (* All the nodes, from small to large. *)
  val nodes : t -> node list

  (* What a node needs directly, from small to large. Empty for an unknown
     node. *)
  val needs : node -> t -> node list

  (* All the nodes, each of them after everything that it needs. If that is
     impossible, because some nodes need each other in a circle, the error is a
     node in that circle. *)
  val order : t -> (node list, node) result

  (* When each node is ready, from the smallest node to the largest. Building a
     node takes [cost node] minutes. It starts as soon as everything that it needs
     is ready, and any number of nodes can be built at the same time. *)
  val ready_at : cost:(node -> int) -> t -> ((node * int) list, node) result
end

module Make (Node : NODE) : PLAN with type node = Node.t = struct
  type node = Node.t

  module Node_map = Map.Make (Node)
  module Node_set = Set.Make (Node)

  type t = Node_set.t Node_map.t

  let empty = Node_map.empty

  let needed node plan =
    Option.value (Node_map.find_opt node plan) ~default:Node_set.empty

  (* Adding a node without any needs makes sure that it is a key of the map. *)
  let add node ~needs plan =
    let extend plan node extra =
      Node_map.add node (Node_set.union extra (needed node plan)) plan
    in
    let plan =
      List.fold_left (fun plan n -> extend plan n Node_set.empty) plan needs
    in
    extend plan node (Node_set.of_list needs)

  let nodes plan = List.map fst (Node_map.bindings plan)
  let needs node plan = Node_set.elements (needed node plan)

  let ( let* ) = Result.bind

  (* [visit] puts a node on the list after everything that it needs. [path] holds
     the nodes that we are in the middle of: to meet one of those again means that
     there is a circle. The set [finished] says what is on the list already. *)
  let order plan =
    let rec visit path result node =
      let* list, finished = result in
      if Node_set.mem node finished then Ok (list, finished)
      else if Node_set.mem node path then Error node
      else
        let path = Node_set.add node path in
        let* list, finished =
          List.fold_left (visit path) (Ok (list, finished)) (needs node plan)
        in
        Ok (node :: list, Node_set.add node finished)
    in
    let* list, _ =
      List.fold_left (visit Node_set.empty) (Ok ([], Node_set.empty)) (nodes plan)
    in
    Ok (List.rev list)

  (* Thanks to the order, the times of all the needs are in the table before we
     look for them. *)
  let ready_at ~cost plan =
    let* list = order plan in
    let times = Hashtbl.create 16 in
    List.iter
      (fun node ->
        let start =
          needs node plan |> List.map (Hashtbl.find times) |> List.fold_left max 0
        in
        Hashtbl.replace times node (start + cost node))
      list;
    Ok (List.map (fun node -> (node, Hashtbl.find times node)) (nodes plan))
end

module Plan = Make (String)

type error =
  | Bad_line of string
  | Cycle of string

let ( let* ) = Result.bind

let parse text =
  let words text =
    String.split_on_char ' ' text |> List.filter (fun word -> word <> "")
  in
  let add result line =
    let* plan = result in
    match List.map words (String.split_on_char ':' line) with
    | [ [] ] -> Ok plan
    | [ [ name ]; needs ] -> Ok (Plan.add name ~needs plan)
    | _ -> Error (Bad_line line)
  in
  List.fold_left add (Ok Plan.empty) (String.split_on_char '\n' text)

let describe ~cost text =
  let* plan = parse text in
  let as_cycle result = Result.map_error (fun node -> Cycle node) result in
  let* order = as_cycle (Plan.order plan) in
  let* times = as_cycle (Plan.ready_at ~cost plan) in
  if order = [] then Ok "nothing to do"
  else
    let last = List.fold_left (fun last (_, time) -> max last time) 0 times in
    Ok (Printf.sprintf "%s: %d minutes" (String.concat ", " order) last)

(* Tests *)

(* TODOs 1 to 3 *)
module Int_plan = Make (Int)
let () = assert (Int_plan.nodes Int_plan.empty = [])
let () = assert (Int_plan.needs 1 Int_plan.empty = [])

(* 4 needs 2 and 3, and both of those need 1. *)
let diamond =
  Int_plan.(
    empty |> add 4 ~needs:[ 3; 2 ] |> add 2 ~needs:[ 1 ] |> add 3 ~needs:[ 1; 1 ])
let () = assert (Int_plan.nodes diamond = [ 1; 2; 3; 4 ])
let () = assert (Int_plan.needs 4 diamond = [ 2; 3 ])
let () = assert (Int_plan.needs 3 diamond = [ 1 ])
let () = assert (Int_plan.needs 1 diamond = [])
let () = assert (Int_plan.(needs 2 (add 2 ~needs:[ 5 ] diamond)) = [ 1; 5 ])

(* TODO 4. There can be more than one good order, so this checks the rules
   instead. *)
let is_good_order plan list =
  let rec check built list =
    match list with
    | [] -> true
    | node :: rest ->
        List.for_all (fun need -> List.mem need built) (Int_plan.needs node plan)
        && check (node :: built) rest
  in
  List.sort compare list = Int_plan.nodes plan && check [] list
let has_good_order plan =
  match Int_plan.order plan with
  | Ok list -> is_good_order plan list
  | Error _ -> false
let () = assert (Int_plan.order Int_plan.empty = Ok [])
let () = assert (has_good_order diamond)
(* Here, the smallest node comes last. *)
let backwards = Int_plan.(empty |> add 1 ~needs:[ 2 ] |> add 2 ~needs:[ 3 ])
let () = assert (has_good_order backwards)
let () = assert (Int_plan.(order (add 1 ~needs:[ 1 ] empty)) = Error 1)
(* 1 needs the circle, but it isn't in the circle. *)
let circle = Int_plan.(backwards |> add 3 ~needs:[ 2 ])
let () =
  assert (
    match Int_plan.order circle with
    | Ok _ -> false
    | Error node -> node = 2 || node = 3)

(* TODO 5 *)
let () =
  assert (
    Int_plan.ready_at ~cost:(fun node -> node) diamond
    = Ok [ (1, 1); (2, 3); (3, 4); (4, 8) ])
let () = assert (Result.is_error (Int_plan.ready_at ~cost:(fun _ -> 1) circle))

(* TODO 6 *)
let needs_in text name = Result.map (Plan.needs name) (parse text)
let () = assert (needs_in "app: ui data\nui: data" "app" = Ok [ "data"; "ui" ])
let () = assert (needs_in "\n  app :  ui  \n\n" "app" = Ok [ "ui" ])
let () = assert (needs_in "app:" "app" = Ok [])
let () = assert (needs_in "app: ui\nui data" "app" = Error (Bad_line "ui data"))
let () = assert (needs_in ": ui" "app" = Error (Bad_line ": ui"))
let () = assert (needs_in "ui data: app" "app" = Error (Bad_line "ui data: app"))
let () = assert (needs_in "a: b: c\noops" "a" = Error (Bad_line "a: b: c"))

(* TODO 7. A part takes as many minutes as its name has letters. *)
let cost = String.length
let () =
  assert (describe ~cost "app: ui\nui: data" = Ok "data, ui, app: 9 minutes")
let () = assert (describe ~cost "" = Ok "nothing to do")
let () = assert (describe ~cost "app: app" = Error (Cycle "app"))
let () = assert (describe ~cost "app: app\noops" = Error (Bad_line "oops"))
