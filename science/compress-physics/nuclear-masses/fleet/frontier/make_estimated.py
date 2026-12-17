#!/usr/bin/env python3
"""Build estimated.csv: NUBASE2020 ground states whose mass excess is marked '#'
(estimated from trends in the mass surface, not measured).

    python3 -I make_estimated.py /path/to/nubase_4.mas20.txt > estimated.csv

Same column layout as data/make_table.py (1-based, inclusive): 1:3 A, 5:8 ZZZi,
19:31 mass excess (keV), 32:42 its uncertainty (keV).  The input is read as text only.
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
    if "#" not in mass:
        continue
    mass, dmass = mass.replace("#", ""), dmass.replace("#", "")
    A, Z = int(a), int(zzzi[:3])
    float(mass), float(dmass)  # both must be plain numbers
    rows.append((A, Z, A - Z, mass, dmass))
rows.sort()
print("Z,N,A,mass_excess_keV,sigma_keV")
for A, Z, N, mass, dmass in rows:
    print(f"{Z},{N},{A},{mass},{dmass}")
