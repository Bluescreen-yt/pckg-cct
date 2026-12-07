#!/bin/bash
if [ -d "/tmp/pckg_test" ]; then
  rm -r /tmp/pckg_test
fi
mkdir -p /tmp/pckg_test/0/bin/pckg
cp -r src/* /tmp/pckg_test/0/bin/pckg/
craftos -i 0 -C /tmp/pckg_test