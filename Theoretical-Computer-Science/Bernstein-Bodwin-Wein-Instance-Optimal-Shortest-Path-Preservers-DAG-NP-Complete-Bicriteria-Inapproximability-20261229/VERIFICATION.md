# Verification

## Mathematical checks
- Frozen main theorem: independent hard mathematical reconstruction by two review workers (science and geometry), including strict inequalities and every reachable endpoint pair, stretch, scaling, exact infimum and rational certificate.
- Frozen linearized-SAT bicriteria companion: independent HARD mathematical reviews by the prior-art and geometry workers. Both confirmed linearization, all-pair exact preservation, simultaneous infima and prescribed polynomial-bit stretch. It is not inferred merely from the main numerical gap; it requires exact preservation in the upper constructions despite large original literal weights.
- Source checked directly against arXiv:2308.13054v4 (27 June 2025), Section 1.5, Open Question 4, and Definitions 1.2 and 1.6. The result does not use Definition 1.9.
- The adjacent Wang–Wein arXiv:2609.12211 integer-weight extremal lower bound answers a different question. Source-specific indexed historical and rolling-date searches, own repository exact-ID searches (math and science) and direct World Research State exact source and topic search found no equivalent result; this priority assessment is provisional, not exhaustive or external validation.
- Standard SAT reductions, cyclic occurrence splitting, shortest-path tight arc characterization and rational LP bit bounds are acknowledged classical tools.

## Exact supplementary replay
Run from this directory with Python 3:
```sh
python verify.py
```
The checker creates ordinary and linearized satisfiability instances, tests both proposed upper constructions and five rational stretches including eleven, and checks every reachable ordered pair. All graph weights are scaled to exact integers; it computes longest original length among candidate shortest paths, so ties are all included. In the linearized family it demands exact preservation regardless of the chosen original stretch parameter.

Recorded output:
```
PASS: 720 graphs, all ordered reachable pairs and all H-shortest ties; maximum vertices 700
```

A separate initial JavaScript BigInt replay checked 720 non-linear instances all endpoint pairs. The executable Python check here is supplemental; the universal proof is in the manuscript. Internal independent reviews and computational checks are not external peer review or a Lean formalization.
