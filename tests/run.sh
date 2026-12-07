#!/bin/bash
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
work="$(mktemp -d "$here/work.XXXXXX")"
trap 'rm -rf "$work"' EXIT
fail=0

check() {
  if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; fail=1; fi
}

SOURCE_DIR="$here/fixture" BUILD_DIR="$work/default" "$here/../scripts/build.sh" > /dev/null
check "default target builds" '[ "$("$work/default/hello")" = hello ]'

SOURCE_DIR="$here/fixture" BUILD_DIR="$work/options" CONFIGURE_OPTIONS="--enable-a --with-b" MAKE_TARGETS="hello extra" \
  INSTALL_DIR="$work/install" "$here/../scripts/build.sh" > /dev/null
check "configure options reach configure" 'grep -q -- "--enable-a --with-b" "$work/options/extra.txt"'
check "install goes to the install directory" '[ -x "$work/install/bin/hello" ]'

if SOURCE_DIR="$here/fixture" BUILD_DIR="$work/broken" MAKE_TARGETS="no-such-target" "$here/../scripts/build.sh" > /dev/null 2>&1; then
  check "a failing make fails the script" false
else
  check "a failing make fails the script" true
fi

exit "$fail"
