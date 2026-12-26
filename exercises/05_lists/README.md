# Lists

The list is the most used data structure in OCaml. In this topic you take lists apart by
hand. In topic 09 you will use ready-made functions that do the same, and by then you will
know how they work.

## The ideas

**What a list is.** A list is one of two things: empty, `[]`, or an element in front of
another list, `first :: rest`. The notation with brackets is short for that:

```ocaml
let same = [ 1; 2; 3 ] = 1 :: 2 :: 3 :: []
```

```text
1 :: ─┐
      2 :: ─┐
            3 :: ─┐
                  []
```

All elements have the same type, and a list never changes. "Adding" an element gives you a
new list that shares the old one.

**The shape of a list function.** Two kinds of list, so two cases:

```ocaml
let rec count_zeros list =
  match list with
  | [] -> 0
  | first :: rest -> (if first = 0 then 1 else 0) + count_zeros rest
```

To build a new list, put something in front of the recursive call:

```ocaml
let rec double_all list =
  match list with
  | [] -> []
  | first :: rest -> (first * 2) :: double_all rest
```

**Patterns can look further.** `[ x ]` fits a list with exactly one element, and
`a :: b :: rest` one with at least two.

**Fast and slow.** The front of a list is close and the end is far away:

| Operation | Time |
| --- | --- |
| `x :: list` | always fast |
| `a @ b` | grows with the length of `a` |
| `List.length list` | grows with the length of `list` |

So collect results at the front, and reverse them once at the end.

## Errors you will meet

- `The constant "0" has type "int" but an expression was expected of type "'a list"`: `@`
  needs a list on both sides. Use `0 :: list` or `[ 0 ] @ list`.
- `this pattern-matching is not exhaustive`: you probably forgot `[]`, or a list with one
  element after a case for two.
- `The value "rest" has type "int list" but an expression was expected of type "int"`: you
  used the rest of the list where you need one element.

## Watch out for

- Elements are separated by semicolons. `[ 1, 2, 3 ]` is a list with a single element,
  which is a tuple.
- `first :: rest` has the element on the left and the list on the right. `list :: x` is
  the wrong way round.

## The exercises

1. `list_basics`: write lists, and use `::` and `@`
2. `list_sum`: turn a list into one value
3. `list_build`: turn a list into another list
4. `list_patterns`: look at several elements at once
5. `list_reverse`: long lists and tail calls
6. `words`: turn text into lists and back

## Further information

- [Lists](https://ocaml.org/docs/lists)
