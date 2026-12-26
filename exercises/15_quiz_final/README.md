# Final quiz

The last exercise is a small build tool. It reads which parts of a program need which other
parts, finds an order in which to build them, and works out how long that takes. Tools such
as dune and make have the same problem at their heart.

It uses a functor, maps, sets, a hash table, results, folds and recursion. This is by far
the largest exercise, so take your time: it is meant to take more than one sitting.

## How to go about it

1. Read the signature `PLAN` and its comments. It is the specification.
2. Get the types right first, in TODOs 1 and 2. When the file compiles, a good part of the
   work is done.
3. Do `empty`, `add`, `nodes` and `needs`. The tests are grouped by TODO, so the line of the
   first failing test shows where you are.
4. Before you write `order`, take a pencil and draw this plan. Find an order by hand, and
   watch how you do it:

   ```text
   app needs ui and data
   ui needs data
   data needs nothing
   ```

5. Write `order` for plans without a circle, and then add the check for circles.
6. After that, `ready_at`, `parse` and `describe` are easier.

## Where to look when you are stuck

| Part | See |
| --- | --- |
| The first line of the functor | topic 12, `sharing_types` |
| `add`, `nodes`, `needs` | topic 14, `maps` and `sets` |
| `order` | topic 14, `sets`, in which `first_repeated` carries a set along |
| `ready_at` | topic 14, `hash_tables` |
| `parse` | topic 08, `binding_operators`, and topic 10 |

## What next?

You know enough now to write real programs. Start a project with `dune init project`, and
pick something small that you would like to have. These are good for more practice:

- [Learn OCaml: all guides](https://ocaml.org/docs)
- [Exercises on ocaml.org](https://ocaml.org/exercises)
- [OCaml on Exercism](https://exercism.org/tracks/ocaml)
- [OCaml Programming: Correct + Efficient + Beautiful](https://cs3110.github.io/textbook/cover.html),
  a complete textbook
