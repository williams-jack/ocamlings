# Values

An OCaml program is a list of definitions. Each `let` gives a name to a value, and
later definitions can use that name. This topic covers the basic types, how to
calculate with them, and how to turn them into text.

## The ideas

**Names.** `let` at the start of a line defines a name for the rest of the file. With
`in`, the name exists for one expression only.

```ocaml
let width = 4

let doubled =
  let extra = width in
  width + extra
```

You can't change a value after you have defined it. A second `let x = ...` makes a new
value that hides the old one.

**Types.** You never have to write types down, but every value has one:

| Type | Examples | Operators and functions |
| --- | --- | --- |
| `int` | `42`, `-7`, `1_000_000` | `+` `-` `*` `/` `mod` |
| `float` | `2.75`, `3.` | `+.` `-.` `*.` `/.` |
| `string` | `"camel"` | `^` joins, `s.[i]` reads a character |
| `char` | `'c'` | |
| `bool` | `true`, `false` | `&&` `\|\|` `not` |
| `unit` | `()` | the result of printing |

OCaml never converts one type into another for you. Use functions such as
`float_of_int`, `int_of_float` and `string_of_int`.

**Everything is an expression.** `if` has a value, so you can use it anywhere:

```ocaml
let temperature = 31
let advice = "Bring " ^ if temperature > 25 then "water" else "a coat"
```

**Doing things.** `print_endline` returns `()`. Use `;` to do one thing after another.
`let () = ...` is the usual way to do something at the top level of a file, and the
tests of these exercises all look like that.

```ocaml
let () =
  print_endline "Hello";
  Printf.printf "%d + %d = %d\n" 1 2 (1 + 2)
```

**Placeholders.** `failwith "TODO"` in an exercise is a placeholder. It fits in any
place, and stops the program when it runs. Replace it with your own code.

## Errors you will meet

- `The value "price" has type "float" but an expression was expected of type "int"`:
  you used an int operator with a float. Use `*.` instead of `*`, or convert.
- `Unbound value "width"`: there is no such name here. Look for a typing mistake, a
  missing `let`, or a local name that you use outside its expression.
- `Syntax error`: the mistake is often just above the place that is shown. A missing
  `in` is the usual reason.
- `This constant has type "string" but an expression was expected of type "unit"`: an
  `if` without `else` can't have a value. Add the `else`.

## Watch out for

- `=` compares contents. `==` asks whether two values are the same object in memory, so
  two equal strings can differ.
- Dividing ints drops the remainder: `7 / 2` is `3`.
- Floats are rounded: `0.1 +. 0.2 = 0.3` is `false`.
- In `if test then a; b`, only `a` belongs to the `if`. Write `if test then (a; b)`.

## The exercises

1. `let_bindings`: name values and calculate with them
2. `local_definitions`: names inside an expression, and names that hide others
3. `numbers`: ints, floats, division and rounding up
4. `strings`: join strings and take them apart
5. `conditionals`: `if`, `&&`, `||` and `not`
6. `formatting`: build text with `Printf.sprintf`
7. `printing`: print things, and do several things in a row

## Further information

- [Values and functions](https://ocaml.org/docs/values-and-functions)
- [Basic data types](https://ocaml.org/docs/basic-data-types)
- [Formatting text](https://ocaml.org/docs/formatting-text)
- [The Printf module](https://ocaml.org/manual/api/Printf.html)
- [The String module](https://ocaml.org/manual/api/String.html)
