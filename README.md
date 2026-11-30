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

For development, install `.[dev]` in `.venv` and run `make format`,
`make check`, and `make test`. Licensed under BSD-3-Clause.
