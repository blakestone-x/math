#!/usr/bin/env python3
"""Build ame2020_gs.csv from the NUBASE2020 file (nubase_4.mas20.txt).

Usage: python3 make_table.py /path/to/nubase_4.mas20.txt > ame2020_gs.csv

Keeps ground states (state digit i == 0) whose mass excess and uncertainty are
experimental (no '#', which marks values estimated from systematics) and whose
uncertainty is positive (this drops 12C, whose mass excess is 0 by definition).
Columns follow the format block at the top of the NUBASE file (1-based, inclusive):
1:3 A, 5:8 ZZZi, 19:31 mass excess (keV), 32:42 its uncertainty (keV).
"""
import sys

rows = []
for line in open(sys.argv[1], encoding="ascii", errors="replace"):
    if line.startswith("#") or len(line) < 42:
        continue
    a, zzzi = line[0:3].strip(), line[4:8].strip()
    mass, dmass = line[18:31].strip(), line[31:42].strip()
    if not a or len(zzzi) != 4 or zzzi[3] != "0":
        continue
    if not mass or not dmass or "#" in mass or "#" in dmass:
        continue
    A, Z = int(a), int(zzzi[:3])
    if float(dmass) <= 0:
        continue
    rows.append((A, Z, A - Z, mass, dmass))
rows.sort()
print("Z,N,A,mass_excess_keV,sigma_keV")
for A, Z, N, mass, dmass in rows:
    print(f"{Z},{N},{A},{mass},{dmass}")
