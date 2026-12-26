# Collections

Lists are good for going through everything. To look something up, count things or remove
duplicates, there are better choices.

## The ideas

| | Holds | Changes in place | Order | Needs a functor |
| --- | --- | --- | --- | --- |
| `Map` | keys with values | no | sorted by key | `Map.Make (Key)` |
| `Set` | each element once | no | sorted | `Set.Make (Element)` |
| `Hashtbl` | keys with values | yes | unspecified | no |
| `Seq` | elements made on demand | no | as they are made | no |

A map or a set is a good first choice. A hash table is often faster, and fits well with
other code that changes things in place.

**Maps and sets** need to know how to compare keys, so you make a module first:

```ocaml
module String_map = Map.Make (String)

let ages = String_map.(empty |> add "Ada" 36 |> add "Alan" 41)
let ada = String_map.find_opt "Ada" ages
let sum = String_map.fold (fun _name age sum -> age + sum) ages 0
```

```ocaml
module Int_set = Set.Make (Int)

let unique = Int_set.(elements (of_list [ 3; 1; 3 ]))
```

**Hash tables** need no functor. This is how you count with one:

```ocaml
let counts = Hashtbl.create 16

let count word =
  let current = Option.value (Hashtbl.find_opt counts word) ~default:0 in
  Hashtbl.replace counts word (current + 1)

let () = List.iter count [ "ox"; "yak"; "ox" ]
```

**Sequences** make their elements only when somebody asks for them. So they can be endless,
as long as you take only a part:

```ocaml
let squares = Seq.map (fun n -> n * n) (Seq.ints 1)
let first_three = List.of_seq (Seq.take 3 squares)
```

## Errors you will meet

- `Unbound value "String_set.mem"`: did you write `Set` instead of `Set.Make (String)`?
- `The constant "1" has type "int" but an expression was expected of type "String_map.key"
  = "string"`: this map has other keys.
- `Fatal error: exception Not_found`: `find` raises this for a missing key. Use `find_opt`.
- `contains the non-generalizable type variable(s)`: OCaml can't tell what an empty table
  will hold. Use it somewhere in the same file, or add a type.

## Watch out for

- Don't compare maps or sets with `=`. Two equal ones can be built differently inside.
  Compare their `bindings` or `elements`, or use the `equal` function of the module.
- `Hashtbl.add` doesn't replace the old value, but hides it. You nearly always want
  `Hashtbl.replace`.
- Don't depend on the order of a hash table. Sort what you get from it.
- A sequence does its work again each time you go through it. Turn it into a list if you
  need it more than once.

## The exercises

1. `maps`: a shop and its stock
2. `sets`: compare lists and find duplicates
3. `hash_tables`: count letters and find anagrams
4. `sequences`: endless lists
5. `word_count`: a complete module that uses a map
6. `memoization`: remember answers to save time

## Further information

- [Sets](https://ocaml.org/docs/sets)
- [Maps](https://ocaml.org/docs/maps)
- [Hash tables](https://ocaml.org/docs/hash-tables)
- [Sequences](https://ocaml.org/docs/sequences)
