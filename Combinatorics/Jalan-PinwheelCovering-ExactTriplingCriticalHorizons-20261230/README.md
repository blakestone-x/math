# Pinwheel covering: exact tripling family and super-dyadic critical horizons

Source Jalan arXiv:2612.45509v1 (submitted 24 Dec 2026) Conjecture 3.8 and Section 8 Problem 2. We prove the five-agent base (3,4,5,6,7) has exact lifetime 34, then construct a family using m+5 agents with exact lifetime 34·3^m by an integer hole-gap potential and four freely concatenable tight templates. This implies f(k)≥34·3^(k−5)+1 for every k≥5, liminf exponential growth base at least 3, and f(k)/2^k→∞. A separate composition argument gives f(k+5)≥34 f(k). The exact critical horizons f(4)=16, f(5)=35, f(6)=103 and uniqueness of extremizers at 5 and 6 are also certified by exhaustive finite enumeration. The source's prior computational observations, base 34-slot witness, exact team compression and doubling principle are credited. No exact asymptotic growth or upper bound for all horizons is claimed.

## Reproduction

Python 3, standard library only:
- `python3 verify.py` reproduces verification.txt: 674 reachable original rest states, 203 post-hole states, busy DAG longest34 and all 23,069 exact potential inequalities; independent cyclic word check.
- `python3 tripling_template.py` reproduces tripling_verification.txt: all four exact seed transitions; direct sanity checks on pair joins at the first three expanded levels. The arbitrary-level proof is in the manuscript.
- `g++ -std=c++17 -O3 horizon_unique.cpp -o horizon_unique` then `./horizon_unique` reproduces horizon_unique_verification.txt. The exact cutoff for capacity pruning is 102 slots, so all discarded failing cases have lifetime <102; this is necessary for the uniqueness assertion. Fresh exact DFS per tuple checks the remaining cases.

Source TeX builds with pdflatex twice.

Verification scope: all three frozen mathematical components independently reconstructed by two hard reviewers. Both Python checks and the final C++17 enumeration were independently replayed, including the tighter 102-slot capacity condition. Direct current proof registry (14,045 entries), relevant own repository trees, primary source and historical/current exact searches found no matching tripling or horizon theorem beyond the source's numerical observations and distinct earlier density-threshold work. Priority remains provisional; no external expert review or full Lean formalization is claimed at this stage.
