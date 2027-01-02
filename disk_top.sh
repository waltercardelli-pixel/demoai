#!/bin/bash

echo "=========================================="
echo " TOP 20 CARTELLE PIU' GRANDI (TOTALE)"
echo "=========================================="
# Cerca in /workspaces e nella home
du -h --max-depth=3 /workspaces "$HOME" 2>/dev/null | sort -hr | head -20

echo ""
echo "=========================================="
echo " DETTAGLIO /workspaces (1° livello)"
echo "=========================================="
du -h --max-depth=1 /workspaces 2>/dev/null | sort -hr

echo ""
echo "=========================================="
echo " DETTAGLIO HOME (1° livello)"
echo "=========================================="
du -h --max-depth=1 "$HOME" 2>/dev/null | sort -hr

echo ""
echo "=========================================="
echo " SPAZIO DISCO GENERALE"
echo "=========================================="
df -h /
