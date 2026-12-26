(* ocamlings: a small exercise runner for learning OCaml.

   Only Stdlib is used, not [unix], so terminal modes and modification times go
   through the [stty] and [stat] commands. *)

let order_file = "exercises.txt"
let hints_file = "hints.txt"

(* The git branch that holds the exercises as shipped; [reset] reads it. *)
let baseline = "main"

let usage =
  "Usage: ocamlings [command]\n\n\
  \  watch         rerun the current exercise when you save it (the default)\n\
  \  list          show every exercise and whether it is done\n\
  \  next          run the first pending exercise\n\
  \  run [name]    run one exercise (default: the first pending one)\n\
  \  hint [name]   show a hint (default: for the first pending exercise)\n\
  \  reset <name>  undo all your changes to an exercise\n\
  \  check         (for maintainers) test the solutions and shipped exercises\n"

(* Exit statuses: 0 = pass, 1 = fail, 2 = the runner was misused or is
   misconfigured. *)
let die fmt =
  Printf.ksprintf
    (fun msg ->
      prerr_endline ("ocamlings: " ^ msg);
      exit 2)
    fmt

(* {1 Files} *)

let read_file path = In_channel.with_open_bin path In_channel.input_all

let exercise_names () =
  read_file order_file |> String.split_on_char '\n' |> List.map String.trim
  |> List.filter (fun line -> line <> "")

(* "03_numbers.ml" holds the exercise "numbers": the digits only order the files. *)
let exercise_of_file file =
  let stem = Filename.chop_suffix file ".ml" in
  let is_digit c = '0' <= c && c <= '9' in
  match String.index_opt stem '_' with
  | Some i when String.for_all is_digit (String.sub stem 0 i) ->
      String.sub stem (i + 1) (String.length stem - i - 1)
  | _ -> stem

(* All (name, path) pairs matching <root>/<topic>/<NN>_<name>.ml. *)
let sources root =
  let entries dir = Sys.readdir dir |> Array.to_list |> List.sort compare in
  entries root
  |> List.map (Filename.concat root)
  |> List.filter Sys.is_directory
  |> List.concat_map (fun dir ->
         entries dir
         |> List.filter (fun file -> Filename.check_suffix file ".ml")
         |> List.map (fun file ->
                (exercise_of_file file, Filename.concat dir file)))

let find_source root name =
  match List.filter (fun (n, _) -> n = name) (sources root) with
  | [ (_, path) ] -> path
  | [] ->
      die "%s is in %s, but there is no %s/*/NN_%s.ml" name order_file root name
  | _ -> die "there is more than one exercise named %s under %s/" name root

let exercise_path name =
  if not (List.mem name (exercise_names ())) then
    die "no exercise named '%s' (try: ocamlings list)" name;
  find_source "exercises" name

let shell command =
  flush_all ();
  Sys.command command

(* The exit status and standard output of a command. *)
let capture command =
  let out = Filename.temp_file "ocamlings" ".out" in
  Fun.protect
    ~finally:(fun () -> Sys.remove out)
    (fun () ->
      let status = shell (command ^ " >" ^ Filename.quote out) in
      (status, read_file out))

(* {1 Hints}

   [hints_file] holds a "[name]" line before the text of each hint. Only a line that
   is nothing but the name of an exercise counts: a hint can have lines that begin
   with a bracket too. *)

let find_hint name =
  let headings = List.map (fun name -> "[" ^ name ^ "]") (exercise_names ()) in
  let is_heading line = List.mem (String.trim line) headings in
  let rec skip = function
    | [] -> None
    | line :: rest when String.trim line = "[" ^ name ^ "]" -> (
        match take [] rest with "" -> None | hint -> Some hint)
    | _ :: rest -> skip rest
  and take hint = function
    | line :: rest when not (is_heading line) -> take (line :: hint) rest
    | _ -> String.trim (String.concat "\n" (List.rev hint))
  in
  skip (String.split_on_char '\n' (read_file hints_file))

let print_hint name =
  match find_hint name with
  | Some hint -> print_endline hint
  | None -> die "%s has no hint for %s" hints_file name

(* {1 Terminal} *)

let is_terminal fd = shell (Printf.sprintf "test -t %d" fd) = 0

(* Only clear the screen and use colour on a real terminal, never in a pipe. *)
let interactive =
  lazy (Sys.getenv_opt "TERM" <> Some "dumb" && is_terminal 1)

let colour code text =
  if Lazy.force interactive then Printf.sprintf "\027[%sm%s\027[0m" code text
  else text

let green = colour "32"
let red = colour "31"
let yellow = colour "33"
let bold = colour "1"

let clear_screen () =
  if Lazy.force interactive then print_string "\027[H\027[2J"
  else print_endline ("\n" ^ String.make 60 '-')

let logo =
  {|   __         _
 _/ o\      _/ \_
(___  \    /     \
    \  \__/       \      ocamlings
     \             |\    one hump at a time
      \_  _____   /  *
       |_|     |_||}

let print_logo () = print_endline (yellow logo ^ "\n")

let print_progress finished total =
  let width = 40 in
  let filled = if total = 0 then 0 else width * finished / total in
  let head = if filled < width then ">" else "" in
  let rest = max 0 (width - filled - 1) in
  Printf.printf "Progress: [%s%s] %d/%d\n"
    (green (String.make filled '#' ^ head))
    (red (String.make rest '-'))
    finished total

(* {1 Compiling and running} *)

type outcome =
  | Compile_error
  | Runtime_failure
  | Done

(* Ctrl-C stopped an exercise during a silent check. *)
exception Interrupted of string

let with_temp_dir f =
  let dir = Filename.temp_file "ocamlings" "" in
  Sys.remove dir;
  Sys.mkdir dir 0o700;
  let cleanup () =
    Array.iter (fun x -> Sys.remove (Filename.concat dir x)) (Sys.readdir dir);
    Sys.rmdir dir
  in
  Fun.protect ~finally:cleanup (fun () -> f dir)

(* [-linkall] links in [Printexc], whose message for a failed assertion spells
   out the file and line. Without it, OCaml prints a bare Assert_failure(...).

   Unless [quiet], the compiler and the program write straight to the
   terminal, so the learner sees their output verbatim. *)
let attempt ~quiet name path =
  let succeeds prog args =
    let null = if quiet then Some Filename.null else None in
    let status =
      shell (Filename.quote_command prog ?stdout:null ?stderr:null args)
    in
    (* A command killed by a signal gives 255, or 130 from some shells. *)
    if quiet && (status = 255 || status = 130) then raise (Interrupted name);
    status = 0
  in
  with_temp_dir (fun dir ->
      let cmo = Filename.concat dir (name ^ ".cmo") in
      let exe = Filename.concat dir (name ^ ".byte") in
      if
        not
          (succeeds "ocamlc" [ "-c"; "-o"; cmo; path ]
          && succeeds "ocamlc" [ "-linkall"; "-o"; exe; cmo ])
      then Compile_error
      else if not (succeeds "ocamlrun" [ exe ]) then Runtime_failure
      else Done)

let is_done name =
  attempt ~quiet:true name (find_source "exercises" name) = Done

(* Run one exercise, showing its output and a verdict. *)
let show_exercise name =
  let path = exercise_path name in
  Printf.printf "Running %s (%s)\n" name path;
  Printf.printf "Topic notes: %s\n\n"
    (Filename.concat (Filename.dirname path) "README.md");
  let outcome = attempt ~quiet:false name path in
  print_newline ();
  (match outcome with
  | Compile_error ->
      Printf.printf "%s %s does not compile.\n" (red "FAIL:") name
  | Runtime_failure ->
      Printf.printf "%s %s compiles, but failed when it ran.\n" (red "FAIL:") name
  | Done ->
      Printf.printf "%s %s is done.\nCompare with: %s\n" (green "PASS:") name
        (find_source "solutions" name));
  outcome

(* Restore the shipped version of an exercise. *)
let reset_exercise name =
  let path = exercise_path name in
  let spec = Filename.quote (baseline ^ ":./" ^ path) in
  match capture ("git show " ^ spec ^ " 2>/dev/null") with
  | 0, text ->
      Out_channel.with_open_bin path (fun oc -> output_string oc text);
      Ok ()
  | _ -> Error (Printf.sprintf "%s is not committed on '%s'" path baseline)

(* {1 Commands: each returns true for success} *)

let print_list is_done =
  let names = exercise_names () in
  let print (topic, finished) name =
    let this_topic = Filename.basename (Filename.dirname (exercise_path name)) in
    if this_topic <> topic then print_endline ("\n" ^ bold this_topic);
    let ok = is_done name in
    Printf.printf "  %s  %s\n%!"
      (if ok then green "done   " else yellow "pending")
      name;
    (this_topic, if ok then finished + 1 else finished)
  in
  let _, finished = List.fold_left print ("", 0) names in
  print_newline ();
  print_progress finished (List.length names)

let list () =
  print_logo ();
  print_list is_done;
  true

let all_done total =
  print_logo ();
  print_endline "Every exercise is done. Congratulations!\n";
  print_progress total total;
  true

let first_pending () =
  List.find_opt (fun name -> not (is_done name)) (exercise_names ())

(* Apply [f] to the named exercise, or else to the first pending one. *)
let on_exercise name f =
  match if name = None then first_pending () else name with
  | Some name -> f name
  | None -> all_done (List.length (exercise_names ()))

let run name =
  on_exercise name (fun name ->
      let outcome = show_exercise name in
      if outcome = Compile_error || outcome = Runtime_failure then
        Printf.printf "Stuck? Try: ./ocamlings hint %s\n" name;
      outcome = Done)

let hint name =
  on_exercise name (fun name ->
      ignore (exercise_path name);
      print_hint name;
      true)

let reset name =
  match reset_exercise name with
  | Ok () ->
      Printf.printf "%s is back to its original state.\n" name;
      true
  | Error reason -> die "cannot reset: %s" reason

(* {1 Watch mode} *)

(* Modification time and size, from GNU or else BSD/macOS [stat]. Empty if the
   file is missing, which happens briefly when some editors save. *)
let file_stamp path =
  let file = Filename.quote path in
  snd
    (capture
       (Printf.sprintf
          "{ stat -c '%%y %%s' %s || stat -f '%%Fm %%z' %s; } 2>/dev/null" file
          file))

type event = Key of char | File_changed

(* Wait for a key press, or for the stamp of [path] to differ from [before].
   Reads give up after half a second, which is when we look at the file. Ctrl-C
   arrives as an ordinary key here, so it can't be lost while [stat] runs. *)
let wait_for_event path before =
  let _, saved = capture "stty -g" in
  let rec poll () =
    match input_char stdin with
    | key -> Key key
    | exception End_of_file ->
        let now = file_stamp path in
        if now <> "" && now <> before then File_changed else poll ()
  in
  (* Being killed must not leave the terminal in this mode either. *)
  let on_kill = Sys.signal Sys.sigterm (Signal_handle (fun _ -> raise Sys.Break)) in
  Fun.protect
    ~finally:(fun () ->
      ignore (shell ("stty " ^ Filename.quote (String.trim saved)));
      Sys.set_signal Sys.sigterm on_kill)
    (fun () ->
      ignore (shell "stty -icanon -echo -isig min 0 time 5");
      poll ())

let print_menu ~finished =
  let item key label = bold key ^ ":" ^ label in
  let items =
    (if finished then [ item "n" "next" ] else [])
    @ [ item "h" "hint"; item "l" "list"; item "r" "run"; item "x" "reset" ]
    @ [ item "q" "quit" ]
  in
  Printf.printf "\n%s ? %!" (String.concat " / " items)

let watch () =
  if not (is_terminal 0 && is_terminal 1) then die "watch needs a terminal";
  let names = exercise_names () in
  let status = Hashtbl.create 100 in
  print_endline "Checking which exercises are done...";
  List.iter (fun name -> Hashtbl.replace status name (is_done name)) names;
  let is_done = Hashtbl.find status in
  let rec next () =
    match List.find_opt (fun name -> not (is_done name)) names with
    | Some name -> visit name
    | None ->
        clear_screen ();
        all_done (List.length names)
  and visit name =
    let path = exercise_path name in
    (* Take the stamp first, so that edits made during a run count. *)
    let before = file_stamp path in
    clear_screen ();
    print_logo ();
    Hashtbl.replace status name (show_exercise name = Done);
    print_newline ();
    print_progress (List.length (List.filter is_done names)) (List.length names);
    let rec menu () =
      print_menu ~finished:(is_done name);
      react ()
    and react () =
      match wait_for_event path before with
      | File_changed | Key 'r' -> visit name
      | Key 'n' when is_done name -> next ()
      | Key 'n' ->
          print_endline ("\n\n" ^ name ^ " is not done yet.");
          menu ()
      | Key 'h' ->
          print_endline "\n";
          print_hint name;
          menu ()
      | Key 'l' ->
          clear_screen ();
          print_list is_done;
          Printf.printf "Current exercise: %s\n" name;
          menu ()
      | Key 'x' ->
          Printf.printf "\n\nUndo all your changes to %s (y/n)? %!" path;
          confirm_reset ()
      | Key ('q' | '\004') ->
          print_newline ();
          true
      | Key '\003' -> raise Sys.Break
      | Key _ -> react ()
    and confirm_reset () =
      match wait_for_event path before with
      | Key ('y' | 'Y') -> (
          match reset_exercise name with
          | Ok () -> visit name
          | Error reason ->
              print_endline ("\nCannot reset: " ^ reason ^ ".");
              menu ())
      | Key ('n' | 'N' | 'q') ->
          print_newline ();
          menu ()
      | File_changed -> visit name
      | Key '\003' -> raise Sys.Break
      | Key _ -> confirm_reset ()
    in
    menu ()
  in
  next ()

(* {1 Checking the project itself} *)

let check () =
  let names = exercise_names () in
  let all_ok = ref true in
  let report ok name detail =
    if not ok then all_ok := false;
    Printf.printf "  %-4s  %-22s %s\n%!" (if ok then "ok" else "FAIL") name detail
  in
  let check_unlisted root =
    List.iter
      (fun (name, path) ->
        if not (List.mem name names) then
          report false name (path ^ " is not listed in " ^ order_file))
      (sources root)
  in
  (* A file's number is its place among its topic's lines in [order_file]. *)
  let check_numbers root =
    ignore
      (List.fold_left
         (fun (topic, previous) name ->
           let path = find_source root name in
           let dir = Filename.dirname path in
           let number = if dir = topic then previous + 1 else 1 in
           let expected = Printf.sprintf "%02d_%s.ml" number name in
           if Filename.basename path <> expected then
             report false name (path ^ " should be named " ^ expected);
           (dir, number))
         ("", 0) names)
  in
  print_endline "Reference solutions (each must pass):";
  List.iter
    (fun name ->
      let path = find_source "solutions" name in
      match attempt ~quiet:true name path with
      | Done -> report true name "passes"
      | Compile_error | Runtime_failure ->
          report false name "does not pass:";
          ignore (attempt ~quiet:false name path))
    names;
  check_unlisted "solutions";
  check_numbers "solutions";
  print_endline "\nShipped exercises (each must fail):";
  List.iter
    (fun name ->
      let path = find_source "exercises" name in
      match attempt ~quiet:true name path with
      | Compile_error -> report true name "fails to compile"
      | Runtime_failure -> report true name "fails when run"
      | Done -> report false name "passes, but should fail")
    names;
  List.iter
    (fun name ->
      if find_hint name = None then
        report false name ("has no hint in " ^ hints_file))
    names;
  check_unlisted "exercises";
  check_numbers "exercises";
  List.map (fun name -> Filename.dirname (find_source "exercises" name)) names
  |> List.sort_uniq compare
  |> List.iter (fun dir ->
         if not (Sys.file_exists (Filename.concat dir "README.md")) then
           report false (Filename.basename dir) "has no README.md");
  print_endline (if !all_ok then "\nCheck passed." else "\nCheck FAILED.");
  !all_ok

let () =
  let args = List.tl (Array.to_list Sys.argv) in
  let command =
    match args with
    | [] | [ "watch" ] -> watch
    | [ "list" ] -> list
    | [ "next" ] | [ "run" ] -> fun () -> run None
    | [ "run"; name ] -> fun () -> run (Some name)
    | [ "hint" ] -> fun () -> hint None
    | [ "hint"; name ] -> fun () -> hint (Some name)
    | [ "reset"; name ] -> fun () -> reset name
    | [ "check" ] -> check
    | [ ("help" | "-h" | "--help") ] ->
        print_string usage;
        exit 0
    | _ ->
        prerr_string usage;
        exit 2
  in
  if not (Sys.file_exists order_file) then
    die "%s not found: run ocamlings from the project root" order_file;
  if Sys.command "sh scripts/check-tools.sh" <> 0 then exit 2;
  match command () with
  | ok -> exit (if ok then 0 else 1)
  | exception Sys.Break ->
      print_newline ();
      exit 130
  | exception Interrupted name ->
      prerr_endline
        ("\nocamlings: interrupted while checking " ^ name
       ^ ". If it never stopped, look for an endless loop in it.");
      exit 130
  | exception Sys_error msg -> die "%s" msg
