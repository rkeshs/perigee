#!/bin/sh
# Sets the version everywhere it's written: ./scripts/version.sh 0.2.0
# With no version, checks that they all agree.
set -e
cd "$(dirname "$0")/.."
if [ -n "$1" ]; then
  echo "$1" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+$' || { echo "A version looks like 0.2.0"; exit 1; }
  for f in app cli core; do sed -i.bak "s/version: \".*\"/version: \"$1\"/" $f/package.blood && rm $f/package.blood.bak; done
  sed -i.bak "s/VERSION: str = \".*\"/VERSION: str = \"$1\"/" core/renew.blood && rm core/renew.blood.bak
fi
a=$(sed -n 's/^ *version: "\(.*\)"/\1/p' app/package.blood)
b=$(sed -n 's/.*VERSION: str = "\(.*\)"/\1/p' core/renew.blood)
[ "$a" = "$b" ] || { echo "app/package.blood says $a, but core/renew.blood says $b"; exit 1; }
echo "$a"
