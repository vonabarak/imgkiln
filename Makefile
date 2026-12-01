UV ?= uv

.PHONY: format check test
format:
	"$(UV)" run --locked python scripts/python_style.py

check:
	"$(UV)" run --locked python scripts/python_style.py --check
	"$(UV)" run --locked python -m mypy src tests scripts

test:
	"$(UV)" run --locked python -m pytest
