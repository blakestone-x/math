# Verification record

Primary problem: [Ameli, Koana, Nederlof and Wang, IPEC 2026.15](https://doi.org/10.4230/LIPIcs.IPEC.2026.15), [arXiv:2604.25585](https://arxiv.org/abs/2604.25585), §5, Open Question 2. The precise question is the largest induced matching of the strong-connectivity compatibility matrix under arc-set union. The source's in/out-branching characterization and classical directed matrix-tree theorem are the basis for the determinant upper bound; no new generic determinant or branching method is claimed.

The lower bound is compared explicitly with the elementary fixed-cardinality bidirected-star construction. The proof does not assume a fine-grained complexity conjecture, determine the exact capacity, or establish the stronger constant-factor asymptotic in the source's Conjecture 5.1.

## Exact finite certificate

```
python verify.py
```

No dependencies beyond Python 3. The code enumerates the complete reflexive transitive relations and greedily generates the specified triangular family in insertion order with deterministic tie-breaking. It independently verifies every required lower-triangular cell and diagonal by forward and reverse reachability, rather than merely reusing the cut-based construction.

The five-vertex construction yields 886 pairs and 392,941 checked cells. It also directly constructs a seven-vertex induced family of 363 pairs by the equal-sum method and tests all 131,769 matrix cells. The root coordinator independently reran the exact checker and obtained identical logs.

The three-page PDF was compiled and every page visually checked.
