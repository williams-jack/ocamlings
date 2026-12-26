# Pattern matching

`match` chooses what to do from the shape of a value. It does the work of a `switch`, but
it can also look inside values and give names to their parts. Most OCaml code is built
around it.

## The ideas

**Cases.** OCaml tries the cases from top to bottom and uses the first one that fits.

```ocaml
let describe n =
  match n with
  | 0 -> "none"
  | 1 | 2 | 3 -> "a few"
  | n when n < 0 -> "less than none"
  | _ -> "many"
```

This shows most of what a pattern can be:

| Pattern | Fits |
| --- | --- |
| `0`, `"tea"`, `'x'` | exactly this value |
| `n` | everything, and names it `n` |
| `_` | everything, without a name |
| `1 \| 2` | either of them |
| `'a' .. 'z'` | a range of characters |
| `(0, _)` | a pair whose first half is 0 |
| `('a' .. 'z' as c)` | the range, and names the character `c` |

A guard, `when`, adds a condition to a case.

**Pairs.** To look at two values at the same time, put them in a pair:

```ocaml
let advice is_raining is_cold =
  match (is_raining, is_cold) with
  | true, true -> "stay in"
  | true, false -> "take an umbrella"
  | false, _ -> "go out"
```

**`function`.** When a function does nothing but match on its last argument, this is
shorter:

```ocaml
let is_space = function
  | ' ' | '\t' | '\n' -> true
  | _ -> false
```

## Errors you will meet

The compiler checks your cases. These are warnings, so your program still runs, but they
nearly always point at a real mistake:

- `this pattern-matching is not exhaustive`: some values fit no case. The message gives
  an example of one. If it happens when the program runs, you get `Match_failure`.
- `this match case is unused`: an earlier case already fits everything that this one
  does. Move it up.

## Watch out for

- **A name in a pattern doesn't compare.** `| limit -> ...` fits everything and calls it
  `limit`, even if you have a `limit` already. Write `| n when n = limit -> ...`.
- The compiler doesn't look at guards when it checks that all cases are covered. End with
  a case without a guard.
- A `match` inside a case needs parentheses around it. Otherwise the cases after it
  belong to the inner `match`.

## The exercises

1. `pattern_matching`: order, `_` and `|`
2. `guards`: conditions, and comparing with a variable
3. `matching_pairs`: match on two values at once
4. `function_keyword`: `function`, ranges and `as`

## Further information

- [Basic data types and pattern matching](https://ocaml.org/docs/basic-data-types)
- [Pattern matching in definitions](https://ocaml.org/docs/values-and-functions)
