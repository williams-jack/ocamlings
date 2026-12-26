# Contributing to OCamlings

Bug reports, clearer hints and new exercises are all welcome. For a new topic or
a change to the runner, please open an issue first, so we can agree on it before
you write it.

## Reporting a problem

Open an issue that says which exercise or command it happened with, what you
expected and what you saw. Include your operating system and the output of
`ocaml -version`.

## Project layout

| Path | What it holds |
| --- | --- |
| `exercises/` | The broken programs, one folder for each topic |
| `solutions/` | A fixed version of every exercise |
| `exercises.txt` | The order of the exercises |
| `hints.txt` | A hint for every exercise |
| `bin/ocamlings.ml` | The runner |
| `scripts/check-tools.sh` | Checks that OCaml 5, opam and dune are available |

## Adding an exercise

1. Write `exercises/<NN>_<topic>/<NN>_<name>.ml`, where the second number is the
   exercise's place in its topic. The name must be unique, and must work as an
   OCaml module name: letters, digits and underscores, starting with a letter.

   ```ocaml
   (* [*] multiplies two ints, and is worked out before [+]:

        let area = 3 * 4 *)

   (* TODO: Double the number. Change only the operator. *)
   let double x = x + 2

   (* TODO: Return the sum of [a] and [b], doubled. Use [double]. *)
   let double_sum a b = failwith "TODO"

   (* Tests *)
   let () = assert (double 4 = 8)
   let () = assert (double 0 = 0)
   let () = assert (double_sum 1 2 = 6)
   ```

   The code must fail, either when compiled or when it runs. It must not loop
   forever, because the runner has no time limit.
   [What makes a good exercise](#what-makes-a-good-exercise) says more.
2. Write the finished version in `solutions/<NN>_<topic>/<NN>_<name>.ml`, with the
   same tests. Leave out the lesson and the `TODO`s. Add a short comment where the
   reason for a choice isn't obvious.
3. Add the hint to `hints.txt`, under a `[<name>]` line. Give each function its own
   paragraph, so that a learner can read only the part they need. Point the way, but
   don't give the code.
4. Add `<name>` to `exercises.txt`, on its own line, where it belongs in the order.
   If it isn't last in its topic, renumber the files after it.
5. Update the topic's exercise count in the [README](README.md#topics). A new
   topic also needs its own `README.md`. Add the exercise to the list in the README
   of its topic, together with any new idea or error message that it brings.
6. Run `make check`, then commit and open a pull request.

`make check` confirms that every solution passes and every shipped exercise fails.
It also reports exercises without a hint, topics without a README, files that are not
listed in `exercises.txt`, and filename numbers that don't match its order. Run it on a
branch made from `main`, not on the branch where you solve the exercises: a solved
exercise is reported as a failure.

## What makes a good exercise

- **It starts with a short lesson.** A comment of about 3 to 12 lines gives the idea and
  an example. The example must not be the answer to a `TODO`. Longer explanations belong
  in the README of the topic.
- **It asks for real work.** Small repairs are good for the first `TODO`, because they show
  a typical mistake. After that, let the learner write two to five functions, from easy to
  hard.
- **It uses only what came before.** Introduce anything new in the lesson, including
  functions from the standard library.
- **Its tests are the specification.** Test every function, and also the edge cases: an
  empty list, zero, a negative number, equal elements, the first error of several. If a
  shortcut would break the rules of a `TODO`, try to write a test that catches it.
- **It can be done step by step.** Once the first repairs are made, the file should compile
  with the other `TODO`s still open. If that isn't possible, because the learner has to
  write a whole module, put that `TODO` last.

## How the runner is designed

The runner aims to stay small and simple. These choices are deliberate:

- **Done means passing.** There is no saved state and nothing to mark: `list` and
  `watch` find out what is done by running the exercises.
- **Standard library only.** The `unix` library comes with OCaml, but it is not
  part of the standard library. `watch` uses the system's `stat` and `stty`
  commands instead, and checks for changes twice a second.
- **Hints are in `hints.txt`**, so that learners don't see them by accident. A new hint
  starts only at a line that is exactly the name of an exercise in brackets.
- **`reset` reads from git.** It restores the version on the local `main` branch,
  so `main` has to stay free of solutions. A new exercise can be reset once it is
  committed there.
- **Each exercise is one file**, so that file is all that `watch` looks at.
- **`check` is a runner command**, so that `make check` can share the runner's
  code.
