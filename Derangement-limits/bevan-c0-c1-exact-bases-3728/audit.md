# Audit and reproduction

Two independent mathematical reviews checked one-column obstructions, strict separation across the feasible cut band, persistence of the relevant left bound except for at most one change, and support coverage of every cut after restriction. The bit-mask oracle uses guarded shifts and extrema to implement exactly the pair constraints; a cold reviewer compared an independent translation against explicit pair checks on all 46,234 permutations per signing through length eight and on every one-point deletion of each rejected permutation through that length (263,771 for C₀ and 264,942 for C₁). Rank normalization is not needed for feasibility. The deepest complete compiled replays are included verbatim.

Using GCC with 32-bit unsigned, run:

```sh
g++ -std=c++17 -O3 -Wall -Wextra -pedantic basis.cpp -o basis
./basis 16 C0 > c0.txt
./basis 15 C1 > c1.txt
python3 verify.py c0.txt c1.txt
```

Each replay row gives depth, griddable permutations, attempted insertions and minimal exclusions. The verifier checks every depth, whether the candidate count is the previous griddable count times the new length, the basis distributions, uniqueness, and equality of the griddable counts with the independent exact generating functions. The compute step is exhaustive after pruning and may take several minutes. It is not evidence from an arbitrary size cutoff: the size bound is proved separately.

Primary-source comparison and targeted exact-list searches on 2026-12-18 did not locate an earlier matching complete proof. The earlier finite-basis results of Waton and Albert–Brignall are credited explicitly. Internal review is not external peer review.
