PYTHON ?= .venv/bin/python

.PHONY: format check test
format:
	"$(PYTHON)" scripts/python_style.py

check:
	"$(PYTHON)" scripts/python_style.py --check

test:
	"$(PYTHON)" -m pytest
