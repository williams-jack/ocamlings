# Modules

A module is a group of definitions with a name. Its signature says which of them the rest
of the program can see. You have used modules since the first topic: `String` and `List`
are two of them.

## The ideas

**Defining one.** The body goes between `struct` and `end`:

```ocaml
module Circle = struct
  let pi = 3.14
  let area radius = pi *. radius *. radius
end

let a = Circle.area 2.
```

**Leaving out the name.** Open a module for one expression:

```ocaml
let b = Circle.(pi *. 2.)

let c =
  let open Circle in
  area 1. +. pi
```

**Hiding things.** A signature, between `sig` and `end`, lists what can be seen. If it
names a type without saying what it is, that type is abstract:

```ocaml
module Password : sig
  type t
  val make : string -> t option
  val length : t -> int
end = struct
  type t = string
  let is_long_enough text = String.length text >= 8
  let make text = if is_long_enough text then Some text else None
  let length = String.length
end
```

Outside this module nobody knows that a `Password.t` is a string, so `make` is the only way
to get one. Every password in the program is long enough, and you never have to check it
again. You can also change the inside later, without breaking any other code.

**Extending one.** `include` copies the contents of another module:

```ocaml
module My_string = struct
  include String
  let is_empty text = text = ""
end
```

**Files are modules.** In a real project, `circle.ml` is the module `Circle`, and
`circle.mli` is its signature. These exercises are one file each, so here you write both in
the same place.

## Errors you will meet

- `Unbound value "Counter.to_int"`: the module doesn't have it, or the signature doesn't
  show it.
- `Signature mismatch`, followed by `The value "empty" is required but not provided`: the
  signature promises something that isn't there.
- `Values do not match`: it is there, but with another type. The message shows the type
  that it has, and then the type that the signature asks for.
- `The value "p" has type "Password.t" but an expression was expected of type "string"`:
  the type is abstract. Use a function from the module to convert it.

## Watch out for

- When you open a module, its names hide yours without a warning. This is a good reason to
  open modules for a small part of the code only.
- In a module, a definition that comes after `include` replaces the included one.

## The exercises

1. `modules`: use a module, write one, and put one in another
2. `local_open`: `let open` and `Module.(...)`
3. `signatures`: choose what to show
4. `abstract_types`: values that are always valid
5. `extending_modules`: `include`
6. `stack_module`: write a module from its signature, and use it

## Further information

- [Modules](https://ocaml.org/docs/modules)
