.PHONY: build check clean tools

build: tools
	dune build

# Every solution must pass and every shipped exercise must fail.
check: build
	./ocamlings check

clean: tools
	dune clean

tools:
	@sh scripts/check-tools.sh
