#!/bin/bash
set -eu
cd "$(dirname "$0")/.."
helper=plugins/pass-the-mouse/skills/pass/scripts/relay.swift
swiftc -warnings-as-errors -typecheck "$helper"
cat "$helper" tests/check.swift | swift -D TESTING -
swift "$helper" preview < examples/task.json | grep -q '"status":"preview"'
if printf '{}' | swift "$helper" preview; then exit 1; fi
python3 tests/package.py
