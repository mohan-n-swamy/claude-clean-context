.PHONY: start

start:
	@tmp=$$(mktemp -d); \
	trap 'rm -rf "$$tmp"' EXIT INT TERM; \
	mkdir -p "$$tmp/home" "$$tmp/mem"; \
	cp examples/MEMORY.before.md "$$tmp/mem/MEMORY.md"; \
	cp examples/.allowlist.example "$$tmp/mem/.allowlist"; \
	HOME="$$tmp/home" python3 memory-distill.py --mem-dir "$$tmp/mem" && \
	HOME="$$tmp/home" sh tests/fixture_test.sh
