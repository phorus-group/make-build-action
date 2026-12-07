# make-build-action

[![GitHub license](https://img.shields.io/badge/license-Apache%20License%202.0-blue.svg?style=flat)](https://www.apache.org/licenses/LICENSE-2.0)

GitHub Action that builds an autotools or make project on a macOS runner and uploads the result.

---

## Table of contents

- [What this action does](#what-this-action-does)
- [Usage](#usage)
- [Inputs](#inputs)
- [Building and contributing](#building-and-contributing)

---

## What this action does

- Installs the Homebrew packages of `brew-packages`.
- Runs `configure` from `working-directory` inside `build-directory`, when a `configure` script exists, with
  the options of `configure-options`.
- Runs `make -j<CPUs>` with the targets of `make-targets`, or the default target.
- Runs `make install` with `DESTDIR` set to `install-directory`, when it is set.
- Writes the result, the build time and the free disk space to the step summary.
- Packs `install-directory`, or the build directory without it, into `<artifact-name>.tar` and
  uploads it as the artifact `artifact-name`. The tar file keeps the file modes, which an artifact
  zip does not.

The shell lines use options that BSD and GNU tools share, and run with the `bash` 3.2 of macOS.

## Usage

```yaml
- uses: phorus-group/make-build-action@main
  with:
    brew-packages: bison mingw-w64
    configure-options: --enable-archs=i386,x86_64 --without-x --without-wayland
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

`tests/run.sh` runs the build script on the fixture project in `tests/fixture`.

## Authors and acknowledgment

Developed and maintained by the [Phorus Group](https://phorus.group) team.
