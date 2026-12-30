# Verification

Independent mathematical reconstructions checked Panse's exact Proposition 2.3, saturation of all pair and cubic counts, the complete Apéry-slice arithmetic parametrization, the conductor and residue uniqueness, and the mixed-difference/Bose–Chowla cubic thresholds.

The supplementary exact checker enumerates all depth-four Kunz vectors with multiplicities 2 through 10, a total of 69,680 semigroups, checks both directions of the characterization, and reconstructs all 13 nontrivial equality cases by generating offset sets. An independent implementation in JavaScript reproduced the same census and equality characterization. The Python checker also exhaustively certifies the first four least attainable multiplicities using incremental cyclic B₃ tests.

```sh
python3 check.py
```

The general proof does not depend on the finite enumeration. Panse arXiv:2612.42217 Proposition 2.3 and Theorem 5.1 imply the centered global minimum, and this immediate consequence is explicitly credited. Eliahou–Fromentin's original construction and classical Bose–Chowla B₃ existence are credited. Focused current and historical searches found no matching full centered equality parametrization or cubic multiplicity threshold.
