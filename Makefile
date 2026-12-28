.PHONY: build test clean

build:
	cargo build --release --workspace

test:
	cargo test --workspace

clean:
	rm -rf target dist
