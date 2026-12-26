# Recursion

A recursive function calls itself. In OCaml this is the normal way to repeat something.
Loops exist, but you will only meet them in topic 13.

## The ideas

**Two parts.** The base case gives an answer straight away. The other case does one step
and leaves the rest to a call with a smaller problem.

```ocaml
let rec factorial n = if n = 0 then 1 else n * factorial (n - 1)
```

To write such a function, trust the recursive call: suppose that `factorial (n - 1)` is
right already. What do you still have to do to get `factorial n`? To see how it runs,
write the steps down:

```text
factorial 3
= 3 * factorial 2
= 3 * (2 * factorial 1)
= 3 * (2 * (1 * factorial 0))
= 3 * (2 * (1 * 1))
= 6
```

**Tail calls.** Above, every multiplication has to wait for the call after it, and all
those waiting steps take up space on the stack. If the recursive call is the very last
thing that happens, nothing waits, and the function can run for millions of steps. The
usual way to get there is a local function that takes the answer so far:

```ocaml
let fast_factorial n =
  let rec loop answer n = if n = 0 then answer else loop (answer * n) (n - 1) in
  loop 1 n
```

```text
loop 1 3
= loop 3 2
= loop 6 1
= loop 6 0
= 6
```

You don't always need this. For a few thousand steps, use the version that is easier to
read.

**Functions that call each other** are defined together, with `let rec ... and ...`.

## Errors you will meet

- `Unbound value "factorial"`, with the hint `If this is a recursive definition, you
  should add the "rec" keyword`: the hint is right.
- `Stack overflow`: the calls never reach the base case, or there are a great many of them
  and they aren't tail calls.
- The program never ends: a tail call that never reaches the base case. Press Ctrl-C.

## Watch out for

- Check that each step gets closer to the base case. `factorial (-1)` never reaches 0.
- `1 + loop rest` is not a tail call, because the addition comes after it. A call in a
  branch of an `if` or a `match` can be one.

## The exercises

1. `recursion`: base case and step, with numbers and text
2. `tail_recursion`: carry the answer along
3. `mutual_recursion`: functions that need each other

## Further information

- [Loops and recursion](https://ocaml.org/docs/loops-recursion)
