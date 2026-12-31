# Verification record

**Two independent nonauthor reviews passed.** The root independently reconstructed the 61-orbit enumeration, all 976 rational entries, and the 5,304 finite-field failures. The cold referee independently used direct canonicalization (24 column permutations and sorted row nibbles), exact Python fractions, and separate C++ binary Gaussian elimination and pair enumeration.

Expected standalone JavaScript terminal (actual exact V8 replay):

```text
{"binaryMasks":65536,"fullRankOrbits":61,"fullRankQ":22560,"fullRankF2":20160,"rationalWitnessEntries":976,"F2LowRankFactors":7576,"F2OrderedPairs":57395776,"F2Fails":5304}
```

Independent exact Python terminal (actual replay):

```text
all masks 65536 direct canonical classes 61 Q 22560 F2 20160 product entries 976 3x3 minors 1952 PASS
```

Each factor was independently checked to have a nonzero 2×2 minor as well. Independent C++ terminal (actual replay):

```text
low=7576 full=20160 pairs=57395776 misses=5304 PASS
```

Commands:

```sh
node verify.js
python3 independent-rational.py
c++ -O2 -std=c++17 independent-f2.cpp -o independent-f2
./independent-f2
```

The Python checker expects the supplied `witness-table.json` in the packet directory. The verifier is exhaustive, finite, and exact; no proof-assistant certification is claimed.

**Source and scope.** Direct primary Rivin arXiv:2508.14901v1 (sections 4.1–4.3 and 7) reports established F2/integer results and numerical evidence only for real transfer. All 5,304 F2 failures are covered by the rational theorem, without disputing their integer failure. Friedenberg–Oneto–Williams arXiv:1701.03191 Table 1, Proposition 4.21 and Remark 4.22 are prior generic and scaling results; no generic dimension claim. The arbitrary-real-matrix question is not resolved. Recent 90-day and older source and proof-registry searches and direct canonical repository comparisons found no matching all-binary rational full-rank theorem; absolute priority is not asserted.

Root replayed all three programs from the supplied files and obtained the exact expected counts. The 5-page PDF was built twice and visually inspected. External review remains pending.
