# Error handling

Files are missing, input is wrong and lists are empty. OCaml has three ways to deal with
that. Two of them are ordinary values, so the type of a function tells you that it can
fail.

## The ideas

| | Use it when | Failure looks like |
| --- | --- | --- |
| `option` | there may be no answer, and the reason is clear | `None` |
| `result` | the caller wants to know what went wrong | `Error reason` |
| exception | something is a mistake in the program, or very rare | `raise Not_found` |

**Options and results** are variants. You can't use the value inside by accident, because
you have to match first:

```ocaml
let first list =
  match list with
  | [] -> None
  | x :: _ -> Some x

let parse text =
  match int_of_string_opt text with
  | Some n -> Ok n
  | None -> Error ("not a number: " ^ text)
```

**Less matching.** The Option and Result modules have functions for common cases.
`map` changes the value inside. `bind` does that with a function that can fail itself.

```ocaml
let doubled = Option.map (fun n -> n * 2) (first [ 4; 5 ])
let or_zero = Option.value (first []) ~default:0
```

**Many steps in a row.** `let*` takes the value out of an `Ok`, and stops everything at
the first `Error`:

```ocaml
let ( let* ) = Result.bind

let add a b =
  let* a = parse a in
  let* b = parse b in
  Ok (a + b)
```

Without it, the same function needs a match inside a match:

```ocaml
let add a b =
  match parse a with
  | Error reason -> Error reason
  | Ok a -> (
      match parse b with
      | Error reason -> Error reason
      | Ok b -> Ok (a + b))
```

**Exceptions** jump out of the calculation to the nearest `try` that handles them:

```ocaml
let age name = try List.assoc name [ ("Ada", 36) ] with Not_found -> 0
```

## Errors you will meet

- `The value "a" has type "(int, string) result" but an expression was expected of type
  "int"`: you still have the box, and not what is in it. Match on it, or use `let*`
  instead of `let`.
- `This expression has type "int" but an expression was expected of type "'a option"`: one
  branch returns an option and the other a plain value. Wrap it in `Some`.
- `Fatal error: exception Not_found`: nobody handled the exception.

## Watch out for

- `try ... with _ -> ...` hides every mistake, even those that you don't expect. Name the
  exceptions that you want to handle.
- Many functions come in two versions. `List.assoc` raises an exception and
  `List.assoc_opt` returns an option.
- `int_of_string_opt` also accepts `"0x10"` and `"1_000"`.

## The exercises

1. `exceptions`: raise them and handle them
2. `options`: values that may be missing
3. `option_module`: the same with less matching
4. `results`: errors with a reason, and a type for the reasons
5. `binding_operators`: many steps with `let*`

## Further information

- [Options](https://ocaml.org/docs/options)
- [Error handling](https://ocaml.org/docs/error-handling)
- [Monads](https://ocaml.org/docs/monads)
