#!/bin/sh
# Check the toolchain. Used by the Makefile and by the runner itself.
status=0

for tool in ocaml opam dune; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "ocamlings: '$tool' is not installed, or not on your PATH." >&2
    status=1
  fi
done

if [ "$status" -ne 0 ]; then
  echo "See \"Setup\" in README.md. If you have already installed it with opam," >&2
  echo "load opam's environment into this shell first: eval \$(opam env)" >&2
  exit 1
fi

version=$(ocaml -version 2>/dev/null | sed 's/.*version \([0-9][0-9.]*\).*/\1/')
case $version in
  5.*) ;;
  *)
    echo "ocamlings: OCaml 5.x is required, but 'ocaml' is version $version." >&2
    echo "See \"Setup\" in README.md." >&2
    exit 1
    ;;
esac
