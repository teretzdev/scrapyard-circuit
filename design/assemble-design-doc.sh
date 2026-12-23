#!/usr/bin/env bash
# Rebuilds SCRAPYARD_CIRCUIT_RAID_DESIGN.md from the 4 part files, byte-for-byte.
# Run from the repository root: bash design/assemble-design-doc.sh
set -euo pipefail
cd "$(dirname "$0")"
out="../SCRAPYARD_CIRCUIT_RAID_DESIGN.md"
cat \
  SCRAPYARD_CIRCUIT_RAID_DESIGN.part1.md \
  SCRAPYARD_CIRCUIT_RAID_DESIGN.part2.md \
  SCRAPYARD_CIRCUIT_RAID_DESIGN.part3.md \
  SCRAPYARD_CIRCUIT_RAID_DESIGN.part4.md > "$out"
echo "Wrote $(cd .. && pwd)/SCRAPYARD_CIRCUIT_RAID_DESIGN.md"
wc -l -c "$out"
