#!/usr/bin/env bash
set -euo pipefail
g++ -O3 -std=c++17 -march=native nearRepair.cpp -o nearRepair
g++ -O3 -std=c++17 -march=native nearAudit.cpp -o nearAudit
python3 seedcheck.py
sed 's/^/CODE /' nearcodes.txt | python3 nearCores.py 4 > anchors
python3 execstat.py ./nearRepair 4 < anchors
python3 execstat.py ./nearAudit < nearcodes.txt
