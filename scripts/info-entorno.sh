#!/bin/bash
echo "=== Entorno de Vespera ==="
echo "Sistema:"
grep PRETTY_NAME /etc/os-release
echo "Kernel:"
uname -r
echo "Plasma:"
plasmashell --version 2>/dev/null
