# Functions

Functions are the main building block of an OCaml program. They are ordinary values: you
can name them, pass them around, and make new ones out of old ones.

## The ideas

**Defining and calling.** Parameters and arguments are separated by spaces. A call is
worked out before any operator, so an argument that is a calculation needs parentheses.

```ocaml
let area width height = width * height
let door = area 80 (190 + 10)
```

**Types.** The type of `area` is `int -> int -> int`: two ints go in, and the part after
the last arrow comes out. `'a` stands for any type. If a type has two of the same letter,
they must be the same type.

**Partial application.** If you leave out the last arguments, you get a function that
waits for them. That is why the most important argument often comes last.

```ocaml
let strip = area 10
let small = strip 3
```

**Functions without a name.** `fun x -> ...` makes a function on the spot. It remembers
the values around it, which is called a closure.

```ocaml
let make_greeter greeting = fun name -> greeting ^ ", " ^ name
let welcome = make_greeter "Welcome"
```

**Pipelines.** `x |> f` means `f x`. A chain of them reads from top to bottom, in the
order in which things happen.

```ocaml
let loud = "  hello " |> String.trim |> String.uppercase_ascii
```

**Labels.** `~name` lets the caller give arguments in any order, and `?(name = default)`
makes one optional.

```ocaml
let price ?(tax = 20) ~amount () = amount + (amount * tax / 100)
let normal = price ~amount:200 ()
let reduced = price ~tax:10 ~amount:200 ()
```

## Errors you will meet

- `The function "String.length" has type string -> int It is applied to too many
  arguments`: you probably left out parentheses, as in `String.length String.trim text`.
- `This is not a function; it cannot be applied`: two values stand next to each other, so
  OCaml thinks that the first one is a function. Look for a missing operator or `;`.
- `This expression has type "int -> int" but an expression was expected of type "int"`:
  the function is still waiting for an argument.
- `this optional argument cannot be erased`: a warning that means that there is no
  ordinary parameter after the optional one. Add one, or `()`.

## Watch out for

- `f -1` means "f minus 1". Write `f (-1)`.
- `( - ) 1` is the function that computes `1 - n`, and not `n - 1`.
- `let f x, y = ...` doesn't define a function with two parameters. Leave out the comma.

## The exercises

1. `functions`: parameters, calls and parentheses
2. `pipelines`: `|>` and `@@`
3. `closures`: functions that return functions, and functions that take them
4. `partial_application`: leave out arguments to make new functions
5. `function_types`: read and write types, including `'a`
6. `labelled_arguments`: `~name`
7. `optional_arguments`: `?(name = default)`

## Further information

- [Values and functions](https://ocaml.org/docs/values-and-functions)
- [Labelled and optional arguments](https://ocaml.org/docs/labels)
