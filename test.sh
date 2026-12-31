#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
if (( $# == 0 )); then
    set -- Week*/tb/test.v
else
    weeks=("$@")
    set --
    for week in "${weeks[@]}"; do
        set -- "$@" "$week/tb/test.v"
    done
fi
for test in "$@"; do
    dir=${test%/tb/test.v}
    iverilog -Wall -g2005 -s test -o "$tmp/sim" "$dir"/src/*.v "$test"
    vvp "$tmp/sim"
done
