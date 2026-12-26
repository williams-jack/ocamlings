# Mutability

Up to now nothing has ever changed: you made new values instead. OCaml also has values that
you can change in place, and loops to go with them. They are useful for counters, caches and
fast algorithms. For most other things, values that never change are easier to understand.

## The ideas

**References** are boxes with a value that you can replace:

```ocaml
let count = ref 0
let () = count := !count + 1
let now = !count
```

| | |
| --- | --- |
| `ref x` | makes a box with `x` in it |
| `!box` | reads it |
| `box := x` | replaces the content |
| `incr box` | adds one to an int |

**Mutable fields.** A field can change if its type says so:

```ocaml
type door = { name : string; mutable is_open : bool }

let front = { name = "front"; is_open = true }
let () = front.is_open <- false
```

**Arrays** have a fixed length, and reading or changing any position is fast:

```ocaml
let squares = Array.init 5 (fun i -> i * i)
let () = squares.(0) <- 100
```

**Loops** do something repeatedly, and have no value of their own:

```ocaml
let () =
  for i = 1 to 3 do
    Printf.printf "%d " i
  done;
  print_newline ()

let halvings =
  let n = ref 100 and steps = ref 0 in
  while !n > 1 do
    n := !n / 2;
    incr steps
  done;
  !steps
```

**Hidden state.** A reference in a closure can be reached by that function only. In this way
you can use mutable values inside, and still show a simple function to the outside.

## Errors you will meet

- `The value "count" has type "int ref" but an expression was expected of type "int"`: you
  used the box instead of its content. Write `!count`.
- `The record field "balance" is not mutable`: add `mutable` to the type.
- `Fatal error: exception Invalid_argument("index out of bounds")`: the positions of an
  array go from 0 to its length minus 1.
- `this expression should have type unit`: a warning. You probably wrote `=` where you
  meant `:=`, so the line compares and then throws the answer away.

## Watch out for

- `!x` reads a reference. For "not", write `not x`.
- `let b = a` doesn't copy a reference, an array or a record with mutable fields. Both
  names stand for the same thing.
- `Array.make 3 (Array.make 3 0)` has the same row three times. Use `Array.make_matrix`.
- Two steps in a branch of an `if` need parentheses, or `begin` and `end`.

## The exercises

1. `references`: boxes, and functions with a hidden state
2. `mutable_fields`: accounts that change, and changes that must not happen halfway
3. `loops`: `for` and `while`
4. `arrays`: change, reverse and sort in place

## Further information

- [Mutability and imperative control flow](https://ocaml.org/docs/mutability-imperative-control-flow)
- [Arrays](https://ocaml.org/docs/arrays)
