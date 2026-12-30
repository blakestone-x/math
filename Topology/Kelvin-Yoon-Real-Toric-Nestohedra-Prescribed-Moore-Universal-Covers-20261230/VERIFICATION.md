# Verification and prior scope

## Independent review

Two independent nonauthor analytic reviews checked the explicit degree-m capped mapping-cylinder triangulation, connected ordinary dual-incidence constraints, full support of every nonzero field top cycle, the suspension chain kernel, torsion preservation under skeleton completion and partial induced subcomplexes, minimal-nonface sizes, the building-set (C) and (D) axioms, Hochster field-linearity criterion, Yoon's integral descent-set decomposition and infinite occurrence condition, and the countable Moore wedge realization via Hurewicz and homology Whitehead. Both passed.

## Exact diagnostic

Run `python3 verify_block.py` with Python's standard library. The independently constructed signed top-boundary checker was executed on q=3..7 and m=2..12:
- 55 fixtures;
- 28,644 top faces;
- 84,832 boundary rows;
- 83,468 two-face ordinary constraints;
- 1,364 exceptional rows, each with residual oriented coefficient ±m and gcd m;
- 2,035 single-vertex deletion certificates via vertex coverage and the full-support kernel property.

All passed. The deletion certificates verify that deleting any one vertex removes a top face, so the analytic full-support criterion excludes a cycle; this is not a separate enumeration of induced subcomplexes. The checks are exact integer diagnostics, not a replacement for the general proof. The other reviewer did not perform a separate computation.

## Primary source and prior

- [Yoon, arXiv:2612.46895v1](https://arxiv.org/abs/2612.46895v1): condition (D), condition (C), Equations (2.2), (2.3), (2.4), and (3.1), Proposition 3.2, infinite right-descent occurrence and Theorem 1.1. These give the sphere-wedge criterion and the integral homology decomposition even independently of condition (L). Explicitly credited, not novel here.
- [Choi and Park, arXiv:1311.7056v1](https://arxiv.org/abs/1311.7056): Lemma 5.6 realizes a simplicial complex as the singleton-induced subcomplex of the nested complex of a minimal-nonface-generated building set. Theorem 5.10 realizes odd-order torsion in integral cohomology of real toric manifolds. The embedding mechanism and earlier torsion realizations are prior; the new construction uses upward closure to force (C)/(D) and controls the complete universal-cover homology, including prime two.
- [Howladar and Ruffoni, arXiv:2611.29073v1](https://arxiv.org/abs/2611.29073): Theorem C gives stable suspension retracts and arbitrary finitely generated abelian direct summands of homology/cohomology of finite-index subgroups of right-angled Artin groups. This is distinct from the complete integral homology and unstabilized Moore universal-cover profile of the non-aspherical real toric spaces here.

Targeted recent and older searches identified these related primary results but no exact equivalent of the prescribed elementary-divisor spectrum in precisely the common universal cover. External priority remains provisional.

## Scope

Elementary-divisor types refer to cyclic primary factors of the torsion subgroup; each present type occurs countably infinitely often, not an arbitrarily prescribed finite multiplicity. There is no fundamental-group action or other higher-homotopy classification claim, no first torsion realization in real toric topology, and no claim of first characteristic-dependent monomial ideal. The common universal cover is characterized up to homotopy for this constructed family. No external peer review or formal proof-assistant certification.
