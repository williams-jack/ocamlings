# Data types

With your own types you describe what your data can look like. The compiler then stops you
from making anything else, and tells you when you forget a case. Many OCaml programmers
start a program by writing its types.

## The ideas

There are three ways to put data together:

| | Use it for | Example |
| --- | --- | --- |
| Tuple | a few values that belong together for a moment | `(3, "x")` |
| Record | several values, each with a name | `{ name = "Ada"; age = 36 }` |
| Variant | one of several possibilities | `Circle 2.` or `Square 3.` |

**Tuples** are handy for returning two results. Take them apart with a pattern:

```ocaml
let divide a b = (a / b, a mod b)
let quotient, remainder = divide 17 5
```

**Records** have fields. `with` makes a copy with some fields changed:

```ocaml
type person = { name : string; age : int }

let ada = { name = "Ada"; age = 36 }
let older = { ada with age = ada.age + 1 }
let greet { name; _ } = "Hello " ^ name
```

**Variants** list the possibilities. A constructor can carry data:

```ocaml
type payment =
  | Cash
  | Card of string
  | Split of payment * payment

let rec describe payment =
  match payment with
  | Cash -> "cash"
  | Card number -> "card " ^ number
  | Split (a, b) -> describe a ^ " and " ^ describe b
```

`Split` contains two more payments, so this type is recursive, and so is the function that
works on it. Trees are made in the same way.

**Type parameters** make a type work for any kind of content, as in `'a list`:

```ocaml
type 'a tree =
  | Leaf
  | Node of 'a tree * 'a * 'a tree
```

## Errors you will meet

- `Some record fields are undefined: "y"`: a record needs a value for every field.
- `The record field "score" is not mutable`: records don't change. Use
  `{ player with score = ... }`.
- `this pattern-matching is not exhaustive`: you added a constructor, and this match
  doesn't know about it yet. This is one of the most useful messages in OCaml.
- `There is no constructor "Yellow" within type "light"`: add it to the type.

## Watch out for

- If you use `_` as the last case for a variant, the compiler can't warn you when you add
  a constructor. List the cases.
- If two records have a field with the same name, OCaml assumes that you mean the last one
  you defined. A type annotation helps: `(p : person)`.
- Put parentheses around a `match` inside another `match`.
- `Node of a * b` takes two values, so write `Node (x, y)`.

## The exercises

1. `tuples`: return two results at once
2. `variants`: a type with a few fixed values
3. `variant_data`: constructors with data
4. `recursive_variants`: calculations as trees
5. `type_parameters`: a tree for any type
6. `records`: fields, and records in records
7. `record_updates`: change a copy
8. `search_tree`: a sorted tree that finds things quickly

## Further information

- [Basic data types and pattern matching](https://ocaml.org/docs/basic-data-types)
