# Imgkiln

Imgkiln composes disk-image recipes from ordered Python stages. The Gentoo
backend handles package installation, filesystems, kernels, and bootloaders.
It originated in [Corvus](https://github.com/vonabarak/corvus).

The [image builder reference](docs/image-builder.md) covers the Python API,
Gentoo stages, custom recipes, and bundling.

Build a portable recipe archive with:

```sh
python -m imgkiln.bundle build.py build.pyz
IMAGE_BUILD_PLAN=1 python -I -S build.pyz
```

Use `--include-module helper.py` to bundle a sibling recipe module. Planning
requires only Python. Executing the Gentoo stages requires a native Gentoo
builder with Portage, root privileges, and the recipe's system tools.

For development, [install uv](https://docs.astral.sh/uv/getting-started/installation/)
and run `make format`, `make check`, or `make test`. Each target uses uv to
create or update `.venv` and install the development tools from `uv.lock`.
`make check` runs the style checks and strict mypy type checking.
Set `UV_PYTHON` to select a Python version, for example
`UV_PYTHON=3.10 make test`. After changing dependencies, run `uv lock` and
commit the updated lockfile.

Licensed under BSD-3-Clause.
