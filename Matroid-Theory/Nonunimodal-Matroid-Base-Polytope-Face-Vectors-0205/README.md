# Non-unimodal face vectors of matroid base polytopes

**Full negative answer** to [Ferroni–Schröter, Question 3.4](https://doi.org/10.1017/S0963548325000021), on unimodality or even log-concavity of geometric face vectors of matroid base polytopes. The 2025 paper reported that its sparse paving examples through 40 elements were log-concave.

We give an explicit connected rank-21 sparse paving matroid on 46 elements. Its geometric face vector has strict local maxima at indices 17 and 19, with a strict dip at 18. This is an actual matroid-base polytope, not merely a general binary polytope. A second slightly larger example has a wider dip. Direct sums of the construction yield arbitrarily many separated face-vector peaks (the many-peak matroids need not be connected). A finite-field constant-weight code enforces the separated circuit-hyperplane cuts. Established Ferroni–Schröter sparse paving face counts are explicitly credited and independently matched to the new construction.

- [Full proof PDF](Nonunimodal-Matroid-Base-Polytope-Face-Vectors-Ferroni-Schroeter-Question-3-4-Review-0205.pdf)
- [LaTeX](Nonunimodal-Matroid-Base-Polytope-Face-Vectors-Ferroni-Schroeter-Question-3-4-Review-0205.tex)
- [Independent mathematical, primary-source and exact computational audit](Nonunimodal-Matroid-Base-Polytope-Face-Vectors-Ferroni-Schroeter-Question-3-4-Cold-Audit-0205.md)
- [Exact Node.js certificate](matroid-nonunimodal-f-vector-exact-checker-0206.js) · [root independent replay](independent-root-replay.txt). Replays exact face enumeration for small configurations, code fiber sizes, the strict large examples and many-peak products.
- [Related earlier binary-polytope result](../../Discrete-Geometry/Binary-Polytopes-Nonunimodal-Face-Vectors-0200/README.md).

The audit independently checked the prior formula on 79,060 parameter/index cases and all exact counterexample values, as well as the cap geometry, matroid connectedness and code-count proof. Targeted primary-literature searches found no matching resolution; external priority and peer review remain provisional. This is not a claim about independent-set counts, characteristic polynomials, or Whitney numbers. No Lean or external peer review claimed.

**Stronger companion:** [Connected matroids with arbitrarily many peaks](../Connected-Matroids-Arbitrarily-Many-Face-Vector-Peaks-0209/README.md). Uses 2-sums to preserve connectedness (not sparse paving) and independently audited counting bounds.
