# OCamlings

Learn OCaml by repairing and completing small programs, in the style of
[rustlings](https://github.com/rust-lang/rustlings).

## Setup

You need git, OCaml 5.x, opam and dune. OCamlings has been tested on Linux only;
it is untested on macOS and Windows.

1. Install opam: `sudo apt install opam` on Debian or Ubuntu, `brew install opam`
   on macOS, or see [the opam site](https://opam.ocaml.org/doc/Install.html).
2. Install OCaml 5 and dune with opam. Do not use your system's `ocaml` package:
   it is often still version 4.

   ```sh
   opam init
   opam switch create 5.3.0
   eval $(opam env)
   opam install dune
   ```

3. Clone this repository and build the runner. Use `git clone` rather than
   downloading a ZIP, because resetting an exercise needs git.

   ```sh
   git clone https://github.com/williams-jack/ocamlings.git
   cd ocamlings
   make
   ```

   This creates `./ocamlings`. If a tool is missing, it tells you which one.

## Working through the exercises

Start each topic with its README, which explains the ideas, the errors you are likely
to meet and the usual traps. The runner shows where it is.

Then run `./ocamlings` in one terminal and open the file it names in your editor. A
typical exercise has:

- a comment with the one idea it is about, and a small example
- several `TODO`s. The first ones are often small repairs, and after that you write
  whole functions. `failwith "TODO"` marks a place where your code should go
- tests at the bottom, which also show what each function should do. Leave them alone

Work from top to bottom. When a test fails, the message gives its line, so you can see
which function to look at. Some `TODO`s have a rule, such as "do not use the List
module". The runner can't check those, so sticking to them is up to you.

An exercise is done when it compiles and all its tests pass. Then compare your version
with the one in `solutions/`, which has notes on why it is written that way. Press `n`
to go to the next one when you are ready.

The three quizzes are larger programs that bring the topics before them together. Plan
more time for those.

These keys work in watch mode:

| Key | What it does |
| --- | --- |
| `n` | Go to the next exercise, once this one is done |
| `h` | Show a hint |
| `l` | List all the exercises |
| `r` | Run the exercise again |
| `x` | Reset the exercise, after asking you to confirm |
| `q` | Quit |

If your code loops forever, press Ctrl-C to stop it.

If your editor uses `ocaml-lsp-server`, it may report `No config found` on an
exercise file. This is expected, because dune doesn't build the exercises. Go by
the output of `./ocamlings`.

## Topics

The order broadly follows the language guides on
[ocaml.org](https://ocaml.org/docs/values-and-functions). The README of each topic
links to the guides that go with it.

Within a topic, the number at the start of each filename gives the order. The
commands use the name without it: `01_values/03_numbers.ml` is `numbers`.

| Topic | Exercises | What it covers |
| --- | --- | --- |
| [`01_values`](exercises/01_values) | 7 | Naming values, basic types, and how they combine. |
| [`02_functions`](exercises/02_functions) | 7 | Defining, combining and partially applying functions. |
| [`03_pattern_matching`](exercises/03_pattern_matching) | 4 | Choosing what to do from the shape of a value. |
| [`04_recursion`](exercises/04_recursion) | 3 | Repeating work with functions that call themselves. |
| [`05_lists`](exercises/05_lists) | 6 | Building lists and taking them apart by hand. |
| [`06_quiz_basics`](exercises/06_quiz_basics) | 1 | The till of a café. Uses topics 01 to 05. |
| [`07_data_types`](exercises/07_data_types) | 8 | Describing your data with tuples, records and variants. |
| [`08_error_handling`](exercises/08_error_handling) | 5 | Dealing with missing values and failures. |
| [`09_higher_order_functions`](exercises/09_higher_order_functions) | 7 | Passing functions to functions, and the List module's best tools. |
| [`10_quiz_data`](exercises/10_quiz_data) | 1 | The books of a bank. Uses topics 07 to 09. |
| [`11_modules`](exercises/11_modules) | 6 | Grouping code, and choosing what to show the outside world. |
| [`12_functors`](exercises/12_functors) | 3 | Modules that are built from other modules. |
| [`13_mutability`](exercises/13_mutability) | 4 | Changing values in place, and loops. |
| [`14_collections`](exercises/14_collections) | 6 | Sets, maps, hash tables and sequences. |
| [`15_quiz_final`](exercises/15_quiz_final) | 1 | A small build tool, with a functor, maps, sets and results. |

## Keeping your work on a branch

Keep `main` as the untouched exercises, and solve them on a branch:

```sh
git switch -c my-solutions
git commit -am "Solve let_bindings"   # whenever you finish one
```

To start again from scratch, or try a second time, branch from `main`:

```sh
git commit -am "Work in progress"   # skip this if there is nothing to commit
git switch -c second-try main
```

To get new exercises and fixes, update `main` and merge it into your branch:

```sh
git commit -am "Work in progress"   # skip this if there is nothing to commit
git switch main
git pull
git switch my-solutions
git merge --no-edit main
```

To redo a single exercise, reset it. This throws away your changes to the file and
puts back the version that is committed on `main`:

```sh
./ocamlings reset let_bindings
```

## Commands

Run these from the project root.

| Command | What it does |
| --- | --- |
| `./ocamlings` or `./ocamlings watch` | Rerun the current exercise every time you save it |
| `./ocamlings list` | Show every exercise as done or pending, then your progress |
| `./ocamlings next` | Run the first pending exercise |
| `./ocamlings run [name]` | Run one exercise; without a name, the same as `next` |
| `./ocamlings hint [name]` | Show a hint; without a name, for the first pending exercise |
| `./ocamlings reset <name>` | Undo all your changes to an exercise |

`next` and `run` exit with status 0 if the exercise is done and 1 if it is not.
`next` also exits with 0 when every exercise is done. Status 2 means the command
was wrong or the setup is broken.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) to report a problem, add an exercise or
learn how the runner is designed.

## Credits and license

OCamlings is MIT licensed; see [LICENSE](LICENSE). It takes its approach from
[rustlings](https://github.com/rust-lang/rustlings), also MIT licensed, which
is copyright its contributors. OCamlings is not affiliated with the rustlings
project.
