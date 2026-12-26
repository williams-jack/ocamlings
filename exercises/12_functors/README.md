# Functors

A functor makes a module from another module, just as a function makes a value from another
value. You need one when code depends on a type together with its operations. A set, for
example, has to know how to compare its elements.

## The ideas

**What it needs.** The parameter has a signature, which you usually name first:

```ocaml
module type COMPARABLE = sig
  type t
  val compare : t -> t -> int
end
```

**The functor.** Inside it, you can use what the signature lists, and nothing else:

```ocaml
module Range (Item : COMPARABLE) = struct
  let contains low high x = Item.compare low x <= 0 && Item.compare x high <= 0
end
```

**Applying it.** Give it a module that has everything the signature asks for. It can have
more than that. You can use an existing module, or write one on the spot:

```ocaml
module Int_range = Range (Int)
let yes = Int_range.contains 1 10 5

module Length_range = Range (struct
  type t = string
  let compare a b = compare (String.length a) (String.length b)
end)
let also_yes = Length_range.contains "a" "abc" "xy"
```

You will use the functors of the standard library more often than you write your own:
`Map.Make (String)` and `Set.Make (Int)` are in topic 14.

**Sharing types.** If you give the result a signature, its types become abstract, even those
that the caller already knows. `with type` says which of them are not a secret:

```ocaml
module type BOX = sig
  type item
  type t
  val wrap : item -> t
end

module Make_box (Item : COMPARABLE) : BOX with type item = Item.t = struct
  type item = Item.t
  type t = item list
  let wrap item = [ item ]
end

module Int_box = Make_box (Int)
let box = Int_box.wrap 5
```

## Errors you will meet

- `Unbound module "Int_item"`: define the module before the line that uses it.
- `The value "compare" is required but not provided`: your argument lacks something that
  the signature asks for.
- `The constant "5" has type "int" but an expression was expected of type "Int_box.item"`:
  the type is abstract, but it shouldn't be. Add `with type item = Item.t`.

## Watch out for

- Inside the functor, `a > b` compiles, but it uses OCaml's own order and not the one from
  the argument. Use `Item.compare`.
- Don't use a functor if a function will do. For a single operation, it is simpler to pass
  a function, as `List.sort` does.

## The exercises

1. `applying_functors`: write the modules that a functor needs
2. `writing_functors`: write functors, and combine them
3. `sharing_types`: `with type`, and a set of your own

## Further information

- [Functors](https://ocaml.org/docs/functors)
