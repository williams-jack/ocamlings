(* You are writing a small build tool, like dune or make. It reads which part of a
   program needs which other parts, and works out in which order to build them.

   Work in the order of the numbers. TODO 4 is the hardest part of all the
   exercises, so take your time for it, and read the hint if you need to. *)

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

(* TODO 1: Complete the first line, so that the outside knows what a [node] is. *)
module Make (Node : NODE) : PLAN = struct
  type node = Node.t

  (* TODO 2: Choose the type of a plan. A map from each node to the set of nodes
     that it needs works well. *)
  type t = unit

  (* TODO 3 *)
  let empty = ()
  let add node ~needs plan = failwith "TODO"
  let nodes plan = failwith "TODO"
  let needs node plan = failwith "TODO"

  (* TODO 4 *)
  let order plan = failwith "TODO"

  (* TODO 5: Use [order], and a hash table for the nodes that are ready. *)
  let ready_at ~cost plan = failwith "TODO"
end

module Plan = Make (String)

type error =
  | Bad_line of string
  | Cycle of string

(* TODO 6: Read a plan from a text. Every line has a name, a colon, and the names
   that it needs, such as "app: ui data". There can be extra spaces anywhere, and
   empty lines don't count. If there isn't exactly one name in front of exactly
   one colon, the line is a Bad_line. The first bad line is the error. *)
let parse text = failwith "TODO"

(* TODO 7: Read a plan and describe it in one line, such as "data, ui, app: 7
   minutes". That is an order in which you can build everything, and the time
   until the last part is ready. An empty plan gives "nothing to do". *)
let describe ~cost text = failwith "TODO"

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
