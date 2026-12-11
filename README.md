# make-build-action

[![GitHub license](https://img.shields.io/badge/license-Apache%20License%202.0-blue.svg?style=flat)](https://www.apache.org/licenses/LICENSE-2.0)

GitHub Action that builds an autotools or make project on a macOS runner and uploads the result.

---

## Table of contents

- [Usage](#usage)
- [Inputs](#inputs)
- [Building and contributing](#building-and-contributing)

---

## Usage

```yaml
- uses: phorus-group/make-build-action@main
  with:
    brew-packages: pkg-config
    configure-options: --enable-static --disable-docs
    install-directory: dist
```

## Inputs

| Input | Default | What it sets |
|---|---|---|
| `working-directory` | `.` | Directory with the `configure` script or `Makefile` |
| `brew-packages` | | Homebrew packages installed first |
| `configure-options` | | Options passed to `configure` |
| `make-targets` | | Make targets, empty for the default one |
| `build-directory` | `build` | Directory where `configure` and `make` run, relative to `working-directory` |
| `install-directory` | | `DESTDIR` of `make install`, which runs only when this is set |
| `artifact-name` | `make-build` | Name of the uploaded artifact |

## Building and contributing

Run the tests with `tests/run.sh`.

## Authors and acknowledgment

Developed and maintained by the [Phorus Group](https://phorus.group) team.
