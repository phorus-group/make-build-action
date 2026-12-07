#!/bin/bash
set -euo pipefail

source_dir="$(cd "${SOURCE_DIR:-.}" && pwd)"
build_dir="${BUILD_DIR:-build}"
mkdir -p "$build_dir"
build_dir="$(cd "$build_dir" && pwd)"
jobs="$(sysctl -n hw.ncpu 2>/dev/null || nproc)"

read -r -a configure_options <<< "${CONFIGURE_OPTIONS:-}"
read -r -a make_targets <<< "${MAKE_TARGETS:-}"

cd "$build_dir"
if [ -x "$source_dir/configure" ]; then
  "$source_dir/configure" ${configure_options[@]+"${configure_options[@]}"}
fi
make -j"$jobs" ${make_targets[@]+"${make_targets[@]}"}

if [ -n "${INSTALL_DIR:-}" ]; then
  mkdir -p "$INSTALL_DIR"
  make install DESTDIR="$(cd "$INSTALL_DIR" && pwd)"
fi
