#!/bin/bash
if ! command -v craftos >/dev/null 2>&1; then
  printf '%s\n' 'CraftOS-PC is required. Install it and add craftos to PATH.' >&2
  exit 1
fi

if [ -d "/tmp/pckg_test" ]; then
  rm -r /tmp/pckg_test
fi
mkdir -p /tmp/pckg_test/0/app/pckg
mkdir -p /tmp/pckg_test/0/tests/
cp -r src/* /tmp/pckg_test/0/app/pckg/
cp -r tests/* /tmp/pckg_test/0/tests/
cp install.lua /tmp/pckg_test/0/install.lua
craftos -i 0 -C /tmp/pckg_test
