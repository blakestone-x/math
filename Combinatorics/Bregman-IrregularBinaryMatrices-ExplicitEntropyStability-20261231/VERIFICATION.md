# Research record

The entropy-deficit identity, exact conditional Hall-tight matching products, all witness cases, probability and counting bounds, strict discrete concavity, affine-support degree accounting, and both average-degree consequences were independently reconstructed. Each theorem assumes an actual square binary matrix with positive permanent. The zero-permanent case is immediate when expressed without logarithms.

## Exact diagnostic

```
python3 check.py
PASS diagonal_one_matrices=4165 bad_roots=16239 witness_options=50446 conditioned_orders=52044 completion_counts=54856
```

The checker independently enumerates all diagonal-one matrices of orders one through four; any matrix with a chosen perfect matching becomes diagonal-one by permuting columns. It enumerates asymmetric pairs and induced looped paths, confirms a witness and target-to-root reachability for all bad roots, and enumerates the exact conditional perfect matching laws after each eligible prefix. Fractions are exact rational values. Neither proof depends on this finite check.

## Literature and scope

Primary Radhakrishnan 1997 random-order entropy proof and Davies–Jenssen–Perkins–Roberts arXiv:1704.07784v2 Theorem 6 and Corollary 12 were checked. The latter proves stability for regular graphs; no first claim on regular stability. Recent The Nguyen arXiv:2612.40351 concerns weighted permanent row factors and weighted stability, distinct from binary relative Brégman deficit and affine supporting-line stability. The 312-avoiding permanent source motivation is superseded by Jeremy S. Johnson's 2024 dissertation, Corollary 1.7; no new 312 bound is claimed.

Focused historical and rolling recent checks on irregular binary matrices, bounded-row-degree Brégman stability, nonregular average-degree stability and square all-one component deficit found no equivalent result. Current own repository matches were weighted Nguyen work and unrelated references; the direct current WRS catalog (14,045 records) had no matching binary irregular stability title or theorem. Fresh direct AIRR catalog (5,019 records) returned two unrelated spectral Bregman entropy/Poisson entropy matches; no binary permanent stability match. The independent source and historical audit confirmed the scoped distinction from DJPR regular stability and Nguyen weighted stability. Priority remains subject to further literature and expert assessment.
