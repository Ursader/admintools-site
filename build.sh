#!/bin/sh
# Rebuilds index.html after the app's tool list changes: sh build.sh path/to/catalog.rs
set -e
perl tools.pl "$1" > tools.html
cat head.part tools.html foot.part > index.html
