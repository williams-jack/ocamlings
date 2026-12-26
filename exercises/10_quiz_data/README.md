# Quiz: data

A larger program that uses topics 07 to 09. You write the books of a small bank. It reads
commands such as `transfer ada alan 30`, carries them out and reports the balances. Any
step can fail, and then nothing may change.

The types are given. Read them carefully, because they tell you a lot about the functions.

## How to go about it

- Do the TODOs in order. `apply` becomes short once you have a good `change`, and so does
  `run` once you have `parse` and `apply`.
- The accounts never change in place. Each step returns a new list, or an error. So if the
  second half of a transfer fails, there is nothing to undo.
- `let*` is defined at the top of the file. If you find yourself writing
  `| Error e -> Error e`, use it.

## Where to look when you are stuck

| Function | See |
| --- | --- |
| `parse` | topic 08, `binding_operators`, in which you wrote `parse_date` |
| `change` | topic 07, `record_updates`, and topic 09, `list_queries` |
| `apply` | topic 08, `binding_operators` |
| `run` | topic 09, `fold` |
| `report` | topic 09, `map_filter` and `sorting` |
| `describe` | topic 08, `results` |

## Further information

- [A tour of OCaml](https://ocaml.org/docs/tour-of-ocaml)
- [Error handling](https://ocaml.org/docs/error-handling)
