.PHONY: check fmt-check lint hooks

check: fmt-check lint

fmt-check:
	cargo fmt --all -- --check

lint:
	cargo clippy --all-targets -- -D warnings

hooks:
	@bash -o pipefail -c 'curl -fsSL https://raw.githubusercontent.com/dougmaitelli/gh-actions/latest/install-hooks.sh | sh -s -- "make fmt-check lint"'
