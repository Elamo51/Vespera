#!/bin/bash
set -e

LISTA="packages/base.txt"

if [ ! -f "$LISTA" ]; then
    echo "No existe $LISTA"
    exit 1
fi

xargs -a "$LISTA" sudo apt install -y
