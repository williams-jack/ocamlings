# Higher-order functions

A higher-order function takes another function as an argument, or returns one. In topic 05
you wrote the same recursion again and again, with small differences. Here, the recursion
is written once, and you pass in the difference.

## The ideas

**The List functions that you will use most:**

| Function | What you get | Example |
| --- | --- | --- |
| `List.map f` | every element, changed by `f` | `map abs [ -1; 2 ]` is `[ 1; 2 ]` |
| `List.filter f` | the elements for which `f` is true | `filter is_even [ 1; 2 ]` is `[ 2 ]` |
| `List.filter_map f` | the values of each `Some` | |
| `List.concat_map f` | all the lists that `f` returns, joined | |
| `List.find_opt f` | the first match, as an option | |
| `List.exists f`, `List.for_all f` | whether any or all elements pass | |
| `List.partition f` | those that pass, and those that don't | |
| `List.sort f` | a sorted list | `sort compare [ 2; 1 ]` is `[ 1; 2 ]` |
| `List.fold_left f start` | anything you like | see below |

The list always comes last, so they fit together in a pipeline:

```ocaml
let shout_long_words words =
  words
  |> List.filter (fun word -> String.length word > 3)
  |> List.map String.uppercase_ascii
```

**Folds.** `List.fold_left f start list` goes through the list and carries a result along.
`f` gets the result so far and the next element, and returns the new result:

```ocaml
let total = List.fold_left (fun sum n -> sum + n) 0 [ 5; 3; 4 ]
```

| Result so far | Next element | New result |
| --- | --- | --- |
| 0 | 5 | 5 |
| 5 | 3 | 8 |
| 8 | 4 | 12 |

The result can also be a list, an option or a pair. To write a fold, first decide what the
result is for an empty list. That is `start`.

**Sorting.** The function for `List.sort` returns a negative number if its first argument
comes first, a positive number if the second one does, and 0 if they are equal. Most of
the time you use `compare` on part of the data:

```ocaml
let by_length words =
  List.sort (fun a b -> compare (String.length a) (String.length b)) words

let from_high_to_low numbers = List.sort (fun a b -> compare b a) numbers
```

## Errors you will meet

- `This expression has type "int" but an expression was expected of type "bool"`: the
  function for `filter` has to answer yes or no.
- `This expression has type "int" but an expression was expected of type "string"`, inside
  a fold: the arguments of your function are probably the wrong way round. For
  `fold_left`, the result so far comes first. For `fold_right`, it comes last.

## Watch out for

- `List.for_all` is true for an empty list, and `List.exists` is false.
- If you add elements to the front in a fold, the result is reversed. End with `List.rev`.
- Prefer the simplest function that does the job. A `map` or a `filter` is easier to read
  than a fold that does the same.

## The exercises

1. `composition`: make functions out of functions
2. `map_filter`: change and select elements
3. `map_from_scratch`: write those functions yourself
4. `list_queries`: ask questions about a list
5. `fold`: carry a result along
6. `sorting`: write your own order
7. `fold_accumulators`: build lists and groups with a fold

## Further information

- [Higher-order functions](https://ocaml.org/docs/higher-order-functions)
- [Lists](https://ocaml.org/docs/lists)
- [The List module](https://ocaml.org/manual/api/List.html)
