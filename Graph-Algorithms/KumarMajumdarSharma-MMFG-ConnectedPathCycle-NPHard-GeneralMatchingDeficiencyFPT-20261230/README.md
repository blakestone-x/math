# Maximum matching with forcing pairs: connected paths and cycles, and a deficiency parameter

Unweighted maximum matching with positive disjunctive constraints is NP-complete and APX-complete even when the primary graph is one path or one cycle and the forcing graph is a matching.

For arbitrary primary graph G and forcing graph H, we give an exact deterministic algorithm running in `15^d` times a polynomial in the input size, where

`d = |E(G)| − ν(L(G)) − ν(H) = (o + z_H)/2`.

Here o is the number of primary connected components with an odd number of edges; z_H is the matching deficiency of H. The parameter therefore reduces to forcing deficiency (up to parity) on connected primary graphs. If H has a perfect matching and G is connected, solving ordinary feasibility already optimizes unweighted cardinality.

This extends the [earlier exact disjoint-P4, perfect-forcing-pair theorem](https://github.com/blakestone-x/math/blob/3cf05aad94a7820affdd72e5735ed69251f89cfa/Combinatorics/Kumar-Majumdar-Sharma-MMFG-P4-Perfect-Forcing-Matching-20261225/manuscript.md) and credits the source [Kumar–Majumdar–Sharma](https://arxiv.org/abs/2612.38699), earlier weighted hardness, and classical Almost 2-SAT.

- [Manuscript PDF](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Exact diagnostic](verify.py) and [recorded output](checker.log)
- [Verification notes](VERIFICATION.md)

Scope: unweighted cardinality, not arbitrary weights.

