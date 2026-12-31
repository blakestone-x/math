# Rational rank-two Hadamard factorization of every full-rank binary 4×4 matrix

**Exact theorem.** Every binary 4×4 matrix of rank four over Q (equivalently R) is an entrywise product of two rational rank-two matrices. The proof covers 22,560 labeled matrices in 61 row-and-column permutation classes, with an explicit rational witness for each.

In particular, **all 5,304** full-rank binary F2 failures in [Rivin, arXiv:2508.14901v1](https://arxiv.org/abs/2508.14901v1) admit rational, hence real, decompositions. This overturns the universal real-transfer suggestion supported by numerical evidence in §4.3, not a proved real theorem or the valid F2 and integer results. The theorem concerns binary full-rank matrices, not arbitrary real matrices. Generic rank results are prior [Friedenberg–Oneto–Williams, Table 1](https://arxiv.org/abs/1701.03191).

[Manuscript PDF](manuscript.pdf)

## Files and exact replay

- `manuscript.tex`: standalone paper including the complete 61-row witness table.
- `certificate.tsv`: machine-readable canonical classes and vectors, with the two explicitly treated special cases marked.
- `verify.js`: standalone exact checker with embedded certificate; no dependencies.
- `witness-table.json`: literal 59-class rational vectors for independent checker.
- `independent-rational.py`: independent exact Fraction/minor checker.
- `independent-f2.cpp`: independent finite-field pair enumeration.

Run from the packet directory:

```sh
node verify.js
python3 independent-rational.py
c++ -O2 -std=c++17 independent-f2.cpp -o independent-f2
./independent-f2
```

The JavaScript checker enumerates every binary mask, verifies the 61 representatives, all 976 product entries, and 57,395,776 finite-field factor pairs. The independent Python and C++ checkers verify the same results via separate implementations. See VERIFICATION.md. The separate maximum-density all-field result remains a stronger field-size statement for that particular subclass.